"""Check the agent role's ECR pull-through permissions without calling AWS."""

from pathlib import Path
import unittest

from cfnlint.decode import decode
from cfnlint.template import Template

ROOT = Path(__file__).resolve().parents[2]


class ECRPullThroughTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.template, errors = decode(str(ROOT / "templates/aws-stack.yml"))
        if errors:
            raise ValueError(errors)

    def test_inline_policy_only_grants_cache_actions(self):
        policies = self.template["Resources"]["IAMRole"]["Properties"]["Policies"]
        conditional = [p["Fn::If"] for p in policies if "Fn::If" in p]
        cache = [policy for condition, policy, _ in conditional if condition == "AddECRPullThrough"]
        self.assertEqual(len(cache), 1)
        statements = cache[0]["PolicyDocument"]["Statement"]
        self.assertEqual(len(statements), 1)
        self.assertEqual(statements[0]["Effect"], "Allow")
        self.assertCountEqual(statements[0]["Action"], [
            "ecr:CreateRepository",
            "ecr:BatchImportUpstreamImage",
            "ecr:GetImageCopyStatus",
        ])

    def test_agent_role_selects_managed_policy_by_ecr_access_policy(self):
        arns = self.template["Resources"]["IAMRole"]["Properties"]["ManagedPolicyArns"]
        lookups = Template(None, arns).search_deep_keys("Fn::FindInMap")
        self.assertIn(["ECRManagedPolicy", {"Ref": "ECRAccessPolicy"}, "Policy"],
                      [match[-1] for match in lookups])

    def test_pullthrough_modes_keep_their_managed_policies(self):
        conditions = self.template["Conditions"]["AddECRPullThrough"]["Fn::Or"]
        mapping = self.template["Mappings"]["ECRManagedPolicy"]
        for mode, policy in (("readonly-pullthrough", "ReadOnly"), ("poweruser-pullthrough", "PowerUser")):
            with self.subTest(mode=mode):
                self.assertIn({"Fn::Equals": [{"Ref": "ECRAccessPolicy"}, mode]}, conditions)
                self.assertEqual(mapping[mode]["Policy"], f"arn:aws:iam::aws:policy/AmazonEC2ContainerRegistry{policy}")
