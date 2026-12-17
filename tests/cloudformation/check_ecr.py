"""Check the agent role's ECR pull-through permissions without calling AWS."""

from copy import deepcopy
from pathlib import Path
import re
import unittest

from cfnlint.decode import decode
from cfnlint.jsonschema import CfnTemplateValidator
from cfnlint.template import Template

ROOT = Path(__file__).resolve().parents[2]


class ECRPullThroughTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.template, errors = decode(str(ROOT / "templates/aws-stack.yml"))
        if errors:
            raise ValueError(errors)

    def cache_statement(self):
        policies = self.template["Resources"]["IAMRole"]["Properties"]["Policies"]
        conditional = [p["Fn::If"] for p in policies if "Fn::If" in p]
        cache = [policy for condition, policy, _ in conditional if condition == "AddECRPullThrough"]
        self.assertEqual(len(cache), 1)
        statements = cache[0]["PolicyDocument"]["Statement"]
        self.assertEqual(len(statements), 1)
        return statements[0]

    def test_inline_policy_only_grants_cache_actions(self):
        statement = self.cache_statement()
        self.assertEqual(statement["Effect"], "Allow")
        self.assertCountEqual(statement["Action"], [
            "ecr:CreateRepository",
            "ecr:BatchImportUpstreamImage",
            "ecr:GetImageCopyStatus",
        ])

    def test_prefix_validation(self):
        param = self.template["Parameters"]["ECRPullThroughRepositoryPrefix"]
        self.assertEqual(param["Default"], "")
        self.assertEqual(param["MaxLength"], 254)
        for value in ["", "docker-hub", "public/ghcr", "a" * 254]:
            self.assertIsNotNone(re.fullmatch(param["AllowedPattern"], value), value)
        for value in ["a,b", "a*", "a?", "a/", "a//b", "a b", "A"]:
            self.assertIsNone(re.fullmatch(param["AllowedPattern"], value), value)

    def test_cache_scope(self):
        statement = self.cache_statement()
        self.assertNotIn("Condition", statement)
        template = Template(None, deepcopy(self.template), regions=["us-gov-west-1"])
        validator = CfnTemplateValidator(cfn=template)
        for prefix in ["", "docker-hub", "public/ghcr"]:
            with self.subTest(prefix=prefix):
                refs = {"ECRPullThroughRepositoryPrefix": prefix, "AWS::AccountId": "123456789012"}
                scoped = validator.evolve(context=validator.context.evolve(ref_values=refs))
                resources = [value for value, _, _ in scoped.resolve_value(statement["Resource"])]
                arn = f"arn:aws-us-gov:ecr:us-gov-west-1:123456789012:repository/{prefix}/*"
                self.assertEqual(resources, [arn if prefix else "*"])

    def test_agent_role_selects_managed_policy_by_ecr_access_policy(self):
        arns = self.template["Resources"]["IAMRole"]["Properties"]["ManagedPolicyArns"]
        lookups = Template(None, arns).search_deep_keys("Fn::FindInMap")
        self.assertIn(["ECRManagedPolicy", {"Ref": "ECRAccessPolicy"}, "Policy"],
                      [match[-1] for match in lookups])

    def test_pullthrough_modes_keep_their_managed_policies(self):
        conditions = self.template["Conditions"]["AddECRPullThrough"]["Fn::Or"]
        mapping = self.template["Mappings"]["ECRManagedPolicy"]
        modes = {"readonly-pullthrough": "ReadOnly", "poweruser-pullthrough": "PowerUser"}
        self.assertCountEqual(conditions, [
            {"Fn::Equals": [{"Ref": "ECRAccessPolicy"}, mode]} for mode in modes
        ])
        for mode, policy in modes.items():
            with self.subTest(mode=mode):
                self.assertEqual(mapping[mode]["Policy"], f"arn:aws:iam::aws:policy/AmazonEC2ContainerRegistry{policy}")
