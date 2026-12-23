# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/)

## [v6.71.12](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.12) (2026-12-23)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.11...v6.71.12)

### Changed
- Update the Buildkite Agent from v3.138.3 to v3.138.4 on Linux and Windows [#2078](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2078) (@renovate[bot])

<details>
<summary><h3>Agent Changelog (v3.138.4)</h3></summary>

### [v3.138.4](https://github.com/buildkite/agent/releases/tag/v3.138.4)

#### What's Changed

##### 🔒 Security

* Reject path traversal in SSH, HTTP(S) and local repository paths when `--allowed-repositories` is configured by @moskyb in [#4874](https://github.com/buildkite/agent/pull/4874)
* Warn when generating EdDSA keys or using EdDSA, ES256 or RSA keys below 3072 bits for signing or verification by @moskyb in [#4879](https://github.com/buildkite/agent/pull/4879)
* Sign pipelines with P-384 (ES384) and P-521 (ES512) keys using `--signing-aws-kms-key` by @moskyb in [#4880](https://github.com/buildkite/agent/pull/4880)

##### 🏠 Internal

* Keep v3 builds on Go 1.26 to preserve macOS 12 support by @moskyb in [#4878](https://github.com/buildkite/agent/pull/4878) (reverts the dependency update in [#4870](https://github.com/buildkite/agent/pull/4870))
* Restore Dependabot auto-merge for v3 by @moskyb in [#4848](https://github.com/buildkite/agent/pull/4848)
* Dependency updates by @dependabot[bot] in [#4583](https://github.com/buildkite/agent/pull/4583), [#4602](https://github.com/buildkite/agent/pull/4602), [#4636](https://github.com/buildkite/agent/pull/4636), [#4637](https://github.com/buildkite/agent/pull/4637), [#4639](https://github.com/buildkite/agent/pull/4639), [#4654](https://github.com/buildkite/agent/pull/4654), [#4655](https://github.com/buildkite/agent/pull/4655), [#4662](https://github.com/buildkite/agent/pull/4662), [#4664](https://github.com/buildkite/agent/pull/4664), [#4666](https://github.com/buildkite/agent/pull/4666), [#4679](https://github.com/buildkite/agent/pull/4679), [#4680](https://github.com/buildkite/agent/pull/4680), [#4683](https://github.com/buildkite/agent/pull/4683), [#4685](https://github.com/buildkite/agent/pull/4685), [#4713](https://github.com/buildkite/agent/pull/4713), [#4784](https://github.com/buildkite/agent/pull/4784), [#4785](https://github.com/buildkite/agent/pull/4785), [#4825](https://github.com/buildkite/agent/pull/4825), [#4826](https://github.com/buildkite/agent/pull/4826), [#4827](https://github.com/buildkite/agent/pull/4827), [#4855](https://github.com/buildkite/agent/pull/4855), [#4857](https://github.com/buildkite/agent/pull/4857), [#4866](https://github.com/buildkite/agent/pull/4866) and [#4868](https://github.com/buildkite/agent/pull/4868)

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.138.3...v3.138.4

</details>

## [v7.21.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.21.0) (2026-12-23)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.20.0...v7.21.0)

### Added
- Set `ECRPullThroughRepositoryPrefix` to limit the agent role's inline ECR pull-through cache permissions to one repository namespace [#2072](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2072) (@petetomasik)
- Set `DiskMinAvailable` and `DiskMinInodes` to control how much free space and how many free inodes trigger Docker cleanup on Linux [#2068](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2068) (@petetomasik)

### Changed
- Update Buildkite Agent from v4.23.0 to v4.24.0 on Linux and Windows [#2077](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2077) (@renovate[bot])

### Fixed
- Apply `DockerPruneUntil` to hourly Docker cleanup and agent hooks on Linux, including durations in days [#2068](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2068) (@petetomasik)

### Security
- Amazon Linux 2023 booted kernels: AMD64 `6.12.120-145.220.amzn2023.x86_64`; ARM64 `6.12.120-145.220.amzn2023.aarch64`.

<details>
<summary><h3>Agent Changelog (v4.24.0)</h3></summary>

### [v4.24.0](https://github.com/buildkite/agent/releases/tag/v4.24.0)

🎄🏖️☀️ Happy holidays from the Buildkite Agent team!

A huge thank you to everyone who's contributed code, reported bugs, suggested improvements or just put the agent through its paces this year. We hope you get some well-earned downtime over the break, even if your agents don't.

See you in 2027! 💚

#### What's Changed

##### 🔒 Security

* Reject path traversal in SSH and local repository paths when `--allowed-repositories` is configured by @moskyb in [#4873](https://github.com/buildkite/agent/pull/4873)

##### ✨ Added

* Set S3 object tags, GCS object contexts or Azure blob index tags with `buildkite-agent artifact upload --object-attributes` by @tomowatt in [#4690](https://github.com/buildkite/agent/pull/4690)
* Register agents using OIDC tokens instead of agent tokens with `buildkite-agent start --workload-identity-source` (currently in private preview at time of writing) by @moskyb in [#4806](https://github.com/buildkite/agent/pull/4806) and [#4849](https://github.com/buildkite/agent/pull/4849)
* Sign pipelines with HashiCorp Vault Transit using `--signing-vault-transit-key` by @tomowatt in [#4701](https://github.com/buildkite/agent/pull/4701)
* Report job timings to Buildkite when requested, including job phases, hooks, checkout details, program status events and the start time and duration of each agent cleanup operation by @zero51 in [#4764](https://github.com/buildkite/agent/pull/4764), [#4766](https://github.com/buildkite/agent/pull/4766), [#4769](https://github.com/buildkite/agent/pull/4769), [#4840](https://github.com/buildkite/agent/pull/4840), [#4841](https://github.com/buildkite/agent/pull/4841), [#4845](https://github.com/buildkite/agent/pull/4845) and [#4877](https://github.com/buildkite/agent/pull/4877)

##### 🐛 Fixed

* Skip Git credential setup when bootstrap excludes the checkout phase, allowing command containers to run without Git installed by @zhming0 in [#4871](https://github.com/buildkite/agent/pull/4871)
* Reject plugin versions that Git could interpret as options or file paths by @isaacsu in [#4850](https://github.com/buildkite/agent/pull/4850)

##### 🔧 Changed

* Show command-specific flags first in CLI help by @moskyb in [#4839](https://github.com/buildkite/agent/pull/4839)
* Export OTLP job logs in batches so slow collectors don't block job output by @catkins in [#4844](https://github.com/buildkite/agent/pull/4844)

##### 🏠 Internal

* Stop label changes from keeping stale issues open by @moskyb in [#4846](https://github.com/buildkite/agent/pull/4846)
* Restore Dependabot auto-merge with `pull_request` by @moskyb in [#4847](https://github.com/buildkite/agent/pull/4847)
* Fix a typo in the README by @ToBeUnkn0wn in [#4872](https://github.com/buildkite/agent/pull/4872)
* Dependency updates by @dependabot[bot] in [#4788](https://github.com/buildkite/agent/pull/4788), [#4819](https://github.com/buildkite/agent/pull/4819), [#4820](https://github.com/buildkite/agent/pull/4820), [#4821](https://github.com/buildkite/agent/pull/4821), [#4822](https://github.com/buildkite/agent/pull/4822), [#4824](https://github.com/buildkite/agent/pull/4824), [#4851](https://github.com/buildkite/agent/pull/4851), [#4853](https://github.com/buildkite/agent/pull/4853), [#4860](https://github.com/buildkite/agent/pull/4860) and [#4862](https://github.com/buildkite/agent/pull/4862)

#### New Contributors

* @ToBeUnkn0wn made their first contribution in [#4872](https://github.com/buildkite/agent/pull/4872)

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.23.0...v4.24.0

</details>

## [v6.71.11](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.11) (2026-12-18)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.10...v6.71.11)

### Changed
- Tag only GitHub release AMIs `IsReleased=true` and add a `Channel` tag (`release`, `main`, or `branch`) [#2047](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2047) (@petetomasik)
- Apply AMI tags to the underlying EBS snapshots when tagging or copying AMIs [#2049](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2049) (@petetomasik)

### Fixed
- Fix the agent version tag on Linux AMD64 AMIs [#1996](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1996) (@scadu)
- Retry Chocolatey installs after transient failures in Windows image builds [#1997](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1997) (@scadu)

### Security
- Disable kernel TLS on Linux AMIs to mitigate CVE-2026-145930 (Dirty Wrap) [#2074](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2074) (@scadu)
- Refresh Linux image packages during final AMI builds and update release-locked Amazon Linux 2023 kernels for CVE-2026-98432 [#2036](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2036) (@petetomasik)

### Internal
- Fall back to v6 AMIs when CI skips an image build [#2043](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2043) (@scadu)
- Extend the v6 fallback to CIS AMIs and pin `shfmt` [#2045](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2045) (@scadu)
- Keep each build's CloudFormation service role until all its test stacks are deleted [#2042](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2042) (@scadu)

## [v7.20.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.20.0) (2026-12-18)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.19.0...v7.20.0)

### Added
- Add Ubuntu 26.04 LTS for AMD64 and ARM64. Set `LinuxDistribution` to `ubuntu2604`. AMD64 instances need x86-64-v3 support [#2066](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2066) (@dahtey-bk)

### Changed
- Update Buildkite Agent from v4.22.0 to v4.23.0 on Linux and Windows [#2070](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2070) (@renovate[bot])

### Security
- Disable kernel TLS on Linux AMIs to mitigate CVE-2026-145930 (Dirty Wrap) [#2073](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2073) (@scadu)
- Remove ECR push permissions from the `readonly-pullthrough` policy [#2069](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2069) (@petetomasik)
- Amazon Linux 2023 booted kernels: AMD64 `6.12.120-145.219.amzn2023.x86_64`; ARM64 `6.12.120-145.219.amzn2023.aarch64`.

### Internal
- Clean up inactive AMIs after 60 days for `main` builds and 30 days for branch builds [#2071](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2071) (@petetomasik)

<details>
<summary><h3>Agent Changelog (v4.23.0)</h3></summary>

### [v4.23.0](https://github.com/buildkite/agent/releases/tag/v4.23.0)

#### What's Changed

##### ✨ Added
* Add `buildkite-agent api request-token` to exchange an OIDC token for a short-lived Buildkite API access token by @himalb001 in https://github.com/buildkite/agent/pull/4832
* Add `buildkite-agent image optimize` for custom agent images on Linux Buildkite hosted agents by @CerealBoy in https://github.com/buildkite/agent/pull/4817

##### 🔧 Changed
* Log the absolute config file path at `INFO` in `buildkite-agent start` before startup checks run by @moskyb in https://github.com/buildkite/agent/pull/4835

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.22.0...v4.23.0

</details>

## [v7.19.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.19.0) (2026-12-15)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.18.1...v7.19.0)

### Changed
- Update Buildkite Agent from v4.18.0 to v4.22.0 on Linux and Windows [#2064](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2064) [#2065](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2065) (@renovate[bot])
- Update the CIS Amazon Linux 2023 Level 1 source AMIs from v07 to v11 [#2059](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2059) (@petetomasik)

### Fixed
- Restart idle agents instead of replacing Linux instances when the Auto Scaling group is at `MinSize` [#2057](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2057) (@scadu)

### Security
- Enable hybrid post-quantum key exchange by default for SSH and TLS on Amazon Linux 2023 and Schannel TLS on Windows Server 2025. Set `EnablePostQuantumKeyExchange` to `false` if your proxy rejects the larger TLS handshake. This setting doesn't affect the AWS CLI [#2059](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2059) (@petetomasik)
- Amazon Linux 2023 booted kernels: AMD64 `6.12.120-145.219.amzn2023.x86_64`; ARM64 `6.12.120-145.219.amzn2023.aarch64`.

<details>
<summary><h3>Agent Changelog (v4.19.0–v4.22.0)</h3></summary>

### [v4.22.0](https://github.com/buildkite/agent/releases/tag/v4.22.0)

You can now request shallow, blobless and treeless checkouts in pipeline YAML without enabling unrestricted Git flags. Set `checkout.depth` for shallow history, or use `checkout.flags.clone` and `checkout.flags.fetch` with `--filter=blob:none` or `--filter=tree:0`.

The default `checkout-override-mode` changes from `from-job` to `limited`. The `limited` mode also accepts these options from New Build and the Build API. Previously ignored settings may now take effect. To keep the old behavior, set `checkout-override-mode="from-job"` before upgrading.

#### What's Changed

##### 🔧 Changed
* Change the default `checkout-override-mode` from `from-job` to `limited` by @zhming0 in https://github.com/buildkite/agent/pull/4833

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.21.0...v4.22.0

### [v4.21.0](https://github.com/buildkite/agent/releases/tag/v4.21.0)

#### What's Changed

##### 🔧 Changed
* Run jobs whose commit is `HEAD`, such as scheduled builds, under `fail-closed` commit verification by pinning them to the branch tip by @aiven-amartin in https://github.com/buildkite/agent/pull/4802
* Fetch the branch once, instead of twice, for `HEAD` checkouts under `fail-closed` commit verification, so `--depth` is respected by @isaacsu in https://github.com/buildkite/agent/pull/4830

#### New Contributors
* @aiven-amartin made their first contribution in https://github.com/buildkite/agent/pull/4802

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.20.0...v4.21.0

### [v4.20.0](https://github.com/buildkite/agent/releases/tag/v4.20.0)

#### What's Changed

##### 🔒 Security
* Redact workload identity tokens (`bkwi_` and `bkawi_` prefixes) from job logs, including tokens a command creates partway through a job by @himalb001 in https://github.com/buildkite/agent/pull/4816

##### ✨ Added
* Restore and save Git snapshots from Buildkite Cache around the default checkout when a job sets `BUILDKITE_GIT_SNAPSHOTS=true` by @zhming0 in https://github.com/buildkite/agent/pull/4804
* Expand environment variables such as `${GOMODCACHE}` in `target_paths` for `buildkite-agent cache` by @lox in https://github.com/buildkite/agent/pull/4811

#### New Contributors
* @himalb001 made their first contribution in https://github.com/buildkite/agent/pull/4816

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.19.0...v4.20.0

### [v4.19.0](https://github.com/buildkite/agent/releases/tag/v4.19.0)

#### What's Changed

##### ✨ Added
* Install the agent from the `github:buildkite/nix#buildkite-agent` flake on Linux (amd64 or arm64) or Apple silicon macOS by @sj26 in https://github.com/buildkite/agent/pull/4687
* Start an agent paused for a set number of minutes with `--experiment=start-paused` and `--start-paused-timeout-in-minutes` when your organization has startup pauses enabled by @quinn-diesel in https://github.com/buildkite/agent/pull/4624

##### 🔧 Changed
* Honor `Retry-After` on more Buildkite API calls and retry job log uploads when the API returns HTTP 429 by @moskyb in https://github.com/buildkite/agent/pull/4798

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.18.0...v4.19.0

</details>


## [v7.18.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.18.1) (2026-12-09)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.17.0...v7.18.1)

v7.18.0 was tagged but not released. Its Amazon Linux 2023 base AMI lookup didn't pin a kernel line, so its ARM64 AMIs picked up kernel 6.18 while AMD64 stayed on 6.12. v7.18.1 has the same changes plus the 6.12 pin.

### Security
- Amazon Linux 2023 booted kernels: AMD64 `6.12.116-143.222.amzn2023.x86_64`; ARM64 `6.12.116-143.222.amzn2023.aarch64`.

### Fixed
- Pin Amazon Linux 2023 base AMIs to kernel 6.12, so they no longer switch kernel lines between builds [#2062](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2062) (@scadu)

### Changed
- Update Buildkite Agent from v4.15.0 to v4.18.0 on Linux and Windows [#2056](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2056) (@renovate[bot])
- Clarify in the README that templates built from `main` are pre-release builds [#2058](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2058) (@petetomasik)

### Internal
- Clean up old base AMIs [#2052](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2052) (@petetomasik)
- Let retired base AMI families age out [#2053](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2053) (@petetomasik)
- Keep branch build AMIs for 90 days [#2054](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2054) (@petetomasik)
- Pin the Packer image and Amazon plugin used by CI following HCSEC-2026-64 [#2060](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2060) (@omehegan)

<details>
<summary><h3>Agent Changelog (v4.16.0–v4.18.0)</h3></summary>

### [v4.18.0](https://github.com/buildkite/agent/releases/tag/v4.18.0)

#### What's Changed
##### ✨ Added
* Add the preview `bazel setup` command for remote execution and caching on hosted agents by @CerealBoy in https://github.com/buildkite/agent/pull/4775
* Add the `git-accelerator-clonekit` experiment to start fresh checkouts from a prebuilt seed by @isaacsu in https://github.com/buildkite/agent/pull/4776
##### 🐛 Fixed
* Stop `meta-data set-batch` retrying non-retryable errors by @moskyb in https://github.com/buildkite/agent/pull/4792
* Preserve redacted text in program status reports by @mcncl in https://github.com/buildkite/agent/pull/4795
##### 🔧 Changed
* Enable program status by default for the `exec` executor, with an opt-out by @wolfeidau in https://github.com/buildkite/agent/pull/4793
* Stop writing program status comment lines to job logs by @dannymidnight in https://github.com/buildkite/agent/pull/4796
* Default `tool keygen` to ES512 and warn about weakened signing and verification keys; existing EdDSA and 2048-bit RSA keys will now warn by @moskyb in https://github.com/buildkite/agent/pull/4791

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.17.0...v4.18.0

### [v4.17.0](https://github.com/buildkite/agent/releases/tag/v4.17.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### ✨ Added
* Add the experimental `git-accelerator-mirror` experiment, which fetches the build repository through a Git accelerator (pull-through Git cache) set with `--git-accelerator-url` and `--git-accelerator-hosts`, falling back to the repository itself by @isaacsu in https://github.com/buildkite/agent/pull/4763
##### 🐛 Fixed
* Fix `403 SignatureDoesNotMatch` errors when using Buildkite Cache with Google Cloud Storage's S3-compatible endpoint by @zhming0 in https://github.com/buildkite/agent/pull/4771
##### 🏠 Internal
* Bump Alpine agent-base digests to Alpine 3.25.0 (Git 2.56.1) by @buildkate in https://github.com/buildkite/agent/pull/4765
* Separate building a CloneKit seed from publishing it as a mirror by @isaacsu in https://github.com/buildkite/agent/pull/4770


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.16.0...v4.17.0

### [v4.16.0](https://github.com/buildkite/agent/releases/tag/v4.16.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### 🔒 Security
* Fail checkout once, without deleting a reused checkout or printing the value, when a Git flag setting such as `BUILDKITE_GIT_CHECKOUT_FLAGS` can't be parsed, and recreate the checkout directory if it disappears while an on-host mirror is prepared by @isaacsu in https://github.com/buildkite/agent/pull/4754
##### 🐛 Fixed
* Stop logging a false "failed to fsync directory" warning on every cache save and restore on Windows by @zhming0 in https://github.com/buildkite/agent/pull/4741 (based on https://github.com/buildkite/agent/pull/4700 by @SarthakRawat-1)
* Fail Windows jobs that are killed after the cancel grace period, instead of reporting them as passed by @IanButterworth in https://github.com/buildkite/agent/pull/4737
* Return an error instead of crashing when `buildkite-agent env unset` gets an invalid `--input-format` by @SarthakRawat-1 in https://github.com/buildkite/agent/pull/4746
* Check the `--output-format` of `buildkite-agent env set` before changing the job environment, so an invalid format no longer sets the variable by @pcbeingused33 in https://github.com/buildkite/agent/pull/4747
* Recreate the checkout directory at the start of every checkout attempt, so a missing directory no longer fails the attempt by @isaacsu in https://github.com/buildkite/agent/pull/4755
##### 🔧 Changed
* Log when the ping stream becomes unavailable and when it reconnects, instead of logging every routine reconnect by @moskyb in https://github.com/buildkite/agent/pull/4739
* Stop warning when `buildkite-agent meta-data get --default` returns the default for a missing key. The message is now logged at debug level by @zhming0 in https://github.com/buildkite/agent/pull/4742 (based on https://github.com/buildkite/agent/pull/4674 by @Kulraj69)
* Document how to pass a value starting with `-` to `buildkite-agent meta-data set`, using `--` or standard input by @zhming0 in https://github.com/buildkite/agent/pull/4748
##### 🏠 Internal
* Return an explicit result from commit verification by @isaacsu in https://github.com/buildkite/agent/pull/4728
* Extract checkout directory management by @isaacsu in https://github.com/buildkite/agent/pull/4730
* Extract checkout worktree preparation by @isaacsu in https://github.com/buildkite/agent/pull/4731
* Return the pinned commit from checkout verification by @isaacsu in https://github.com/buildkite/agent/pull/4732
* Extract one default Git checkout attempt by @isaacsu in https://github.com/buildkite/agent/pull/4733
* Parse checkout Git flags once per attempt by @isaacsu in https://github.com/buildkite/agent/pull/4749
* Resolve checkout mirror sources once per attempt by @isaacsu in https://github.com/buildkite/agent/pull/4750
* Derive the checkout's fetch plan once for the workspace and mirror by @isaacsu in https://github.com/buildkite/agent/pull/4752
* Make the checkout attempt's inputs and outputs explicit and split run into phases by @isaacsu in https://github.com/buildkite/agent/pull/4753

#### New Contributors
* @Kulraj69 made their first contribution in https://github.com/buildkite/agent/pull/4674
* @IanButterworth made their first contribution in https://github.com/buildkite/agent/pull/4737

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.15.0...v4.16.0

</details>


## [v7.17.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.17.0) (2026-12-04)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.16.0...v7.17.0)

### Security
- Refresh Linux image packages during final AMI builds and update release-locked Amazon Linux 2023 kernels for CVE-2026-98432 [#2035](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2035) (@petetomasik)

### Added
- Tag the EBS snapshots of tagged and copied AMIs with their AMI's tags [#2048](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2048) (@petetomasik)

### Changed
- Update Buildkite Agent from v4.14.0 to v4.15.0 on Linux and Windows [#2041](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2041) (@renovate[bot])
- Tag only GitHub release AMIs `IsReleased=true` and add a `Channel` tag (`release`, `main`, or `branch`) [#2039](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2039) (@petetomasik)
- Update aws-cli to v2.42.7 [#2037](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2037) (@renovate[bot])
- Update docker/compose to v5.8.1 [#2038](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2038) (@renovate[bot])

### Internal
- Pin the shfmt image used by CI [#2040](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2040) (@petetomasik)

<details>
<summary><h3>Agent Changelog (v4.15.0)</h3></summary>

### [v4.15.0](https://github.com/buildkite/agent/releases/tag/v4.15.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### 🔒 Security
* Fix strict commit verification so the commit it checks is the same commit that gets checked out. A branch name in `BUILDKITE_COMMIT` is now checked out as a detached HEAD by @zhming0 in https://github.com/buildkite/agent/pull/4724
* Hide URL credentials and query strings, such as presigned S3 URLs, in artifact download log messages and errors by @zhming0 in https://github.com/buildkite/agent/pull/4727
* Refuse plugin sources containing a `..` path segment when `--allowed-plugins` is set by @zhming0 in https://github.com/buildkite/agent/pull/4729
##### ✨ Added
* Support `ECC_NIST_P384` (ES384) and `ECC_NIST_P521` (ES512) AWS KMS keys for pipeline signing with `--signing-aws-kms-key` by @moskyb in https://github.com/buildkite/agent/pull/4738
##### 🐛 Fixed
* Accept multiline JSON on standard input for `buildkite-agent env set` and `buildkite-agent env unset`, and unset the keys from every JSON array passed to `env unset` by @zhming0 in https://github.com/buildkite/agent/pull/4735 (based on https://github.com/buildkite/agent/pull/4689 by @pcbeingused33)
##### 🏠 Internal
* Move existing-checkout remote mirror repair out of the fetch flow by @isaacsu in https://github.com/buildkite/agent/pull/4702
* Unify checkout ref classification by @isaacsu in https://github.com/buildkite/agent/pull/4705
* Separate checkout retry decisions from cleanup by @isaacsu in https://github.com/buildkite/agent/pull/4706
* Simplify Git operation retry setup by @isaacsu in https://github.com/buildkite/agent/pull/4707
* Keep Git mirrors out of the checkout shell by @isaacsu in https://github.com/buildkite/agent/pull/4708
* Separate cold Git mirror creation from warm updates by @isaacsu in https://github.com/buildkite/agent/pull/4709
* Keep the allowed Git mirror URL scoped to checkout by @isaacsu in https://github.com/buildkite/agent/pull/4710
* Make the cache extraction timeout test deterministic by @isaacsu in https://github.com/buildkite/agent/pull/4722
* Share commit resolution through gitResolveCommit by @zhming0 in https://github.com/buildkite/agent/pull/4725
* Extract on-host Git mirror management from Executor by @isaacsu in https://github.com/buildkite/agent/pull/4723
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4711, https://github.com/buildkite/agent/pull/4712, https://github.com/buildkite/agent/pull/4716, https://github.com/buildkite/agent/pull/4714 and https://github.com/buildkite/agent/pull/4717

#### New Contributors
* @pcbeingused33 made their first contribution in https://github.com/buildkite/agent/pull/4689

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.14.0...v4.15.0

</details>

## [v7.16.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.16.0) (2026-11-30)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.15.0...v7.16.0)

### Security
- Amazon Linux 2023 booted kernels: AMD64 `6.12.115-140.213.amzn2023.x86_64`; ARM64 `6.12.115-140.213.amzn2023.aarch64`. Packages and fixed CVEs: [AMD64](https://s3.amazonaws.com/buildkite-aws-stack/v7.16.0/security-fixes-linux-amd64.txt), [ARM64](https://s3.amazonaws.com/buildkite-aws-stack/v7.16.0/security-fixes-linux-arm64.txt).
  <details><summary>3 CVEs newly listed since v7.15.0</summary>

  - [CVE-2026-99362](https://explore.alas.aws.amazon.com/CVE-2026-99362.html)
  - [CVE-2026-99425](https://explore.alas.aws.amazon.com/CVE-2026-99425.html)
  - [CVE-2026-99676](https://explore.alas.aws.amazon.com/CVE-2026-99676.html)

  </details>

### Changed
- Update Buildkite Agent from v4.13.0 to v4.14.0 on Linux and Windows [#2033](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2033) (@renovate[bot])

<details>
<summary><h3>Agent Changelog (v4.14.0)</h3></summary>

### [v4.14.0](https://github.com/buildkite/agent/releases/tag/v4.14.0)

#### What's Changed
##### ✨ Added
* Support cluster-managed OpenTelemetry job-log export by @CerealBoy in https://github.com/buildkite/agent/pull/4555

##### 🐛 Fixed
* Fix intermittent `operation not permitted` errors when starting job processes under a PTY by @jamiemonserrate in https://github.com/buildkite/agent/pull/4703

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.13.0...v4.14.0

</details>

## [v7.15.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.15.0) (2026-11-27)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.14.0...v7.15.0)

### Security
- Amazon Linux 2023 booted kernels: AMD64 `6.12.115-140.210.amzn2023.x86_64`; ARM64 `6.12.115-140.210.amzn2023.aarch64`. Packages and fixed CVEs: [AMD64](https://s3.amazonaws.com/buildkite-aws-stack/v7.15.0/security-fixes-linux-amd64.txt), [ARM64](https://s3.amazonaws.com/buildkite-aws-stack/v7.15.0/security-fixes-linux-arm64.txt).

### Changed
- Update Buildkite Agent from v4.12.0 to v4.13.0 on Linux and Windows [#2031](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2031) (@renovate[bot])
- Update AWS CLI from v2.40.4 to v2.42.4 on Linux and Windows [#2029](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2029) (@renovate[bot])
- Update Buildx from v0.39.0 to v0.39.1 on Linux [#2028](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2028) (@renovate[bot])

### Internal
- Release builds publish each Amazon Linux 2023 AMI's booted kernel, installed packages and fixed CVEs next to the template, and release notes link them [#2023](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2023) (@dahtey-bk)
- Update the docker-compose plugin used in CI from v5.16.0 to v5.17.0 [#2030](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2030) (@renovate[bot])

<details>
<summary><h3>Agent Changelog (v4.13.0)</h3></summary>

### [v4.13.0](https://github.com/buildkite/agent/releases/tag/v4.13.0)

#### What's Changed
##### 🔒 Security
* Update Ruby packaging dependencies to Mustache 1.1.3 to fix [GHSA-5hrj-7fc3-cmx9](https://github.com/advisories/GHSA-5hrj-7fc3-cmx9), and pleaserun 0.0.35 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4698
##### ✨ Added
* Add an experimental `post-bootstrap` agent hook that runs even if the bootstrap process is killed by @sj26 in https://github.com/buildkite/agent/pull/4673
* Add an opt-in timeout for the `pre-bootstrap` agent hook that rejects the job on expiry by @lucaswilric in https://github.com/buildkite/agent/pull/4676
* Run job bootstrap in Docker on Linux with `--experiment docker-executor` and `--executor docker` by @sj26 in https://github.com/buildkite/agent/pull/4686
##### 🐛 Fixed
* Fix signature verification for pipelines with top-level secrets signed by `buildkite-agent tool sign` or `buildkite-agent pipeline upload` by @lizrabuya in https://github.com/buildkite/agent/pull/4650
* Fix AWS KMS signature verification with `--verification-jwks-file` (set the public key's `kid` to the KMS key ARN) by @scadu in https://github.com/buildkite/agent/pull/4688
##### 🏠 Internal
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4677, https://github.com/buildkite/agent/pull/4678, https://github.com/buildkite/agent/pull/4681, https://github.com/buildkite/agent/pull/4587 and https://github.com/buildkite/agent/pull/4661

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.12.0...v4.13.0

</details>

## [v7.14.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.14.0) (2026-11-25)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.13.1...v7.14.0)

### Added
- Linux instances now wait in `Pending:Wait` until bootstrap starts the agent service, so failed launches are replaced instead of running without an agent. Set the wait with the new `LinuxLaunchTimeout` parameter (default 900 seconds) [#2022](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2022) (@petetomasik)

  Rebuild custom Linux AMIs (`ImageId` or `ImageIdParameter`) with this release before updating: older installers don't complete the launch hook, so their launches are abandoned. A failed Linux launch no longer sends a CloudFormation failure signal, so a replacement can still succeed

### Fixed
- Windows Spot agents now stop taking jobs after an interruption notice. Updates lifecycled from v3.7.0 to v3.7.1 on Linux and Windows [#2026](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2026) (@scadu)

## [v7.13.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.13.1) (2026-11-23)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.13.0...v7.13.1)

### Fixed
- With graceful shutdown enabled, Linux agents now let running jobs finish when a stack update replaces their Auto Scaling group [#2024](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2024) (@def-)

### Internal
- Run Windows Server 2025 CI without an opt-in flag and reuse its weekly base AMI for releases [#2019](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2019) [#2020](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2020) (@scadu)

## [v7.13.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.13.0) (2026-11-19)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.12.0...v7.13.0)

### Security
- Include the Agent change that signs and verifies artifact upload paths in signed jobs [buildkite/agent#4640](https://github.com/buildkite/agent/pull/4640) (@buildkate)

  Upgrade verifying agents before using Agent v4.12.0 to sign pipelines. Older verifying agents may reject jobs signed by this version.

### Changed
- Update Buildkite Agent from v4.11.0 to v4.12.0 on Linux and Windows [#2016](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2016) (@mcncl)

<details>
<summary><h3>Agent Changelog (v4.12.0)</h3></summary>

### [v4.12.0](https://github.com/buildkite/agent/releases/tag/v4.12.0)

#### What's Changed
##### 🔒 Security
* Sign and verify artifact upload paths in signed jobs by @buildkate in https://github.com/buildkite/agent/pull/4640

  Older verifying agents may reject jobs signed by this version. Upgrade verifying agents before using this version to sign pipelines.

##### ✨ Added
* Add OpenTelemetry span events for OSC 7501 reports with the `program-status` experiment enabled by @mcncl in https://github.com/buildkite/agent/pull/4669

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.11.0...v4.12.0

</details>

## [v7.12.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.12.0) (2026-11-18)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.11.1...v7.12.0)

### Security
- Include the Agent fix preventing shell expansion of hook and temporary-directory paths in POSIX hook wrappers [buildkite/agent#4641](https://github.com/buildkite/agent/pull/4641) (@buildkate)
- Include the Agent fix preventing job environment variables from overriding the agent executable used by hook wrappers [buildkite/agent#4645](https://github.com/buildkite/agent/pull/4645) (@swebb)
- Include the Agent fix preventing repository URL normalization from bypassing `--allowed-repositories` [buildkite/agent#4643](https://github.com/buildkite/agent/pull/4643) (@buildkate)

### Added
- Add Windows Server 2025 as an opt-in Windows version through the new `WindowsServerVersion` parameter. It defaults to `2022`, so existing stacks are unaffected. Windows Server 2025 AMIs boot in UEFI mode and need a Nitro-based instance type that supports UEFI [#2002](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2002) (@dahtey-bk)

### Changed
- Update Buildkite agent from v4.10.2 to v4.11.0 [#2013](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2013) (@renovate[bot])
- Update AWS CLI from v2.38.4 to v2.40.4 [#2008](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2008) (@renovate[bot])
- Update Docker Compose from v5.6.1 to v5.8.0 and Buildx from v0.38.1 to v0.39.0 [#2009](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2009), [#2010](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2010) (@renovate[bot])
- Update Git for Windows from v2.56.0 to v2.56.1 [#2006](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2006) (@renovate[bot])
- Document Windows Server 2025 support in the README [#2014](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2014) (@dahtey-bk)

### Internal
- Build and test Windows Server 2025 AMIs on release tags and on builds started with `WINDOWS_2025=true` [#2002](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2002) (@dahtey-bk)
- Update the Go toolchain to v1.27.4, golang.org/x/sync to v0.25.0 and golang.org/x/sys to v0.50.0 [#2007](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2007), [#2011](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2011), [#2012](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2012) (@renovate[bot])
- Update CI plugins aws-assume-role-with-web-identity to v1.8.2 and docker-compose to v5.16.0 [#2005](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2005), [#2009](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2009) (@renovate[bot])

<details>
<summary><h3>Agent Changelog (v4.11.0)</h3></summary>

### [v4.11.0](https://github.com/buildkite/agent/releases/tag/v4.11.0)

#### What's Changed

##### 🔒 Security
* Prevent shell expansion of hook and temporary-directory paths in POSIX hook wrappers by @buildkate in https://github.com/buildkite/agent/pull/4641
* Prevent job environment variables from overriding the agent executable used by hook wrappers by @swebb in https://github.com/buildkite/agent/pull/4645
* Prevent repository URL normalization from bypassing `--allowed-repositories` by @buildkate in https://github.com/buildkite/agent/pull/4643

##### ✨ Added
* Add `buildkite.pull_request_draft` to job spans and OpenTelemetry resources by @jlisee in https://github.com/buildkite/agent/pull/4649
* Add `buildkite.program_status.id` to hook and command spans when program-status reporting is active by @mcncl in https://github.com/buildkite/agent/pull/4667

##### 🐛 Fixed
* Resume polling when the streaming connection drops during job execution by @SarthakRawat-1 in https://github.com/buildkite/agent/pull/4626
* Recover GitHub pull request checkouts when the head ref is missing but the build commit is available by @swebb in https://github.com/buildkite/agent/pull/4642

##### 🏠 Internal
* Isolate checksum files across concurrent E2E runs by @mcncl in https://github.com/buildkite/agent/pull/4632
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4633, https://github.com/buildkite/agent/pull/4634, https://github.com/buildkite/agent/pull/4635, https://github.com/buildkite/agent/pull/4638, https://github.com/buildkite/agent/pull/4652, https://github.com/buildkite/agent/pull/4651, https://github.com/buildkite/agent/pull/4653, https://github.com/buildkite/agent/pull/4658, https://github.com/buildkite/agent/pull/4660 and https://github.com/buildkite/agent/pull/4657

#### New Contributors
* @SarthakRawat-1 made their first contribution in https://github.com/buildkite/agent/pull/4626
* @jlisee made their first contribution in https://github.com/buildkite/agent/pull/4649

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.10.2...v4.11.0

</details>


## [v7.11.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.11.1) (2026-11-12)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.11.0...v7.11.1)

### Changed
- Update Buildkite agent from v4.10.1 to v4.10.2 [#1999](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1999) (@renovate[bot])
- Document that Spot shortages do not trigger On-Demand fallback [#2000](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/2000) (@omehegan)

### Fixed
- Fix the agent version tag on Linux AMD64 AMIs [#1993](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1993) (@scadu)
- Retry failed Chocolatey installs in Windows image builds [#1995](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1995) (@scadu)

### Internal
- Separate CI resource and AMI cleanup schedules [#1998](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1998) (@scadu)

<details>
<summary><h3>Agent Changelog (v4.10.2)</h3></summary>

### [v4.10.2](https://github.com/buildkite/agent/releases/tag/v4.10.2)

#### What's Changed
##### 🐛 Fixed
* Stop `program-status` experiment reports from coming before section headers in the job log, and redact secrets in report messages by @wolfeidau in https://github.com/buildkite/agent/pull/4612
* Flush buffered output after polyglot and binary hooks, so it no longer appears in a later log section or gets lost by @wolfeidau in https://github.com/buildkite/agent/pull/4628
##### 🏠 Internal
* Clarify PR rationale and context visibility guidance by @moskyb in https://github.com/buildkite/agent/pull/4627
* Isolate coverage for process output test helpers by @mcncl in https://github.com/buildkite/agent/pull/4630

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.10.1...v4.10.2

</details>


## [v6.71.10](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.10) (2026-11-06)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.9...v6.71.10)

### Security
- Include the Agent fix preventing Windows environment-variable case variants from bypassing job signature verification and allowlist checks [buildkite/agent#4605](https://github.com/buildkite/agent/pull/4605) (@CerealBoy).
- Include the Agent fix rejecting excessive YAML alias expansion during pipeline upload instead of exhausting memory [buildkite/agent#4579](https://github.com/buildkite/agent/pull/4579) (@dependabot[bot]).

### Changed
- Update the stable Buildkite agent from v3.138.2 to v3.138.3 on Linux and Windows [#1991](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1991) (@renovate[bot]).

### Internal
- Build and test all final AMIs on release tags so change filtering cannot skip release jobs [#1974](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1974) (@scadu).
- Clean up tagged Packer builders older than 24 hours during normal builds and weekly AMI cleanup, and keep service roles until test stacks are deleted [#1975](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1975) (@scadu).
- Allow an optional instance profile for Windows AMI builders and use `packer-ssm` for SSM access in CI. WinRM and runtime stack roles stay unchanged [#1976](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1976) (@scadu).
- Speed up Windows AMI builds and stack tests with `c8a.xlarge` instances and faster gp3 storage. Output AMI storage and published stack defaults stay unchanged [#1977](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1977), [#1978](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1978) (@scadu).

<details>
<summary><h3>Agent Changelog (v3.138.3)</h3></summary>

### [v3.138.3](https://github.com/buildkite/agent/releases/tag/v3.138.3)

#### What's Changed
##### 🔒 Security
* Prevent case variants of Windows job environment variable names from bypassing signature verification and allowlist checks by @CerealBoy in https://github.com/buildkite/agent/pull/4605
* Reject pipeline YAML with excessive alias expansion instead of exhausting memory during `buildkite-agent pipeline upload` by @dependabot[bot] in https://github.com/buildkite/agent/pull/4579
##### 🐛 Fixed
* Prevent unnecessary ping-stream reconnections and keep paused agents paused when receiving keepalives or unknown stream actions by @moskyb in https://github.com/buildkite/agent/pull/4616
##### 🏠 Internal
* Fix copying release binaries to the S3 latest directory in v3 release pipelines by @moskyb in https://github.com/buildkite/agent/pull/4561
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4575, https://github.com/buildkite/agent/pull/4577, https://github.com/buildkite/agent/pull/4578, https://github.com/buildkite/agent/pull/4584, https://github.com/buildkite/agent/pull/4581, https://github.com/buildkite/agent/pull/4580, https://github.com/buildkite/agent/pull/4582, https://github.com/buildkite/agent/pull/4601, https://github.com/buildkite/agent/pull/4603 and https://github.com/buildkite/agent/pull/4604

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.138.2...v3.138.3

</details>


## [v7.11.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.11.0) (2026-11-06)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.10.0...v7.11.0)

### Security
- Include the Agent fix for plugin cache collisions that could run the wrong hooks [buildkite/agent#4610](https://github.com/buildkite/agent/pull/4610) (@ss1909).

### Changed
- Update Buildkite agent from v4.9.0 to v4.10.1 [#1989](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1989) (@renovate[bot]).
- Update Git LFS from v3.8.0 to v3.8.1 [#1985](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1985) (@renovate[bot]).

### Fixed
- Keep graceful agent shutdown running across all instances when an instance has no running agent [#1986](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1986) (@darcylinktree).
- Deploy the scaler for fixed-size stacks when experimental Elastic CI mode is enabled [#1937](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1937) (@nsuma8989).
- Retry transient EC2 metadata failures during Windows bootstrap, with a fresh token on each attempt [#1987](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1987) (@petetomasik).
- Bound stalled AWS commands during Windows termination so termination fallbacks can run before NSSM stops the exit hook [#1988](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1988) (@petetomasik).
- Keep Linux base-image provisioning assets outside `/tmp` so mounting it as tmpfs does not hide uploaded files [#1943](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1943) (@omehegan).

### Internal
- Fail image builds when built-in plugin submodules are incomplete or modified, and verify installed Windows plugin hooks [#1980](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1980) (@petetomasik).
- Replace Parfait with the AWS CLI stack-creation waiter and print resource inventory or failure events in CI [#1971](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1971) (@petetomasik).
- Update the AMI cleanup pipeline's aws-assume-role-with-web-identity plugin to v1.8.1 [#1984](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1984) (@renovate[bot]).
- Track Agent v3 updates on the v6 branch with Renovate [#1990](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1990) (@scadu).

<details>
<summary><h3>Agent Changelog (v4.10.0–v4.10.1)</h3></summary>

### [v4.10.1](https://github.com/buildkite/agent/releases/tag/v4.10.1)

#### What's Changed
##### 🐛 Fixed
* Fix jobs hanging after a hidden command fails when debug logging is enabled by @olihou in https://github.com/buildkite/agent/pull/4589
* Correct agent token setup instructions after Linux package installation when a configuration already exists by @omehegan in https://github.com/buildkite/agent/pull/4617

#### New Contributors
* @olihou made their first contribution in https://github.com/buildkite/agent/pull/4589

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.10.0...v4.10.1

### [v4.10.0](https://github.com/buildkite/agent/releases/tag/v4.10.0)

#### What's Changed

This release supports longer-lived job-dispatch streams and application-level keepalives, reducing unnecessary reconnections.

##### 🔒 Security
* Prevent plugin cache collisions from running the wrong hooks by @ss1909 in https://github.com/buildkite/agent/pull/4610

##### 🐛 Fixed
* Fix shutdown hangs after failed job acceptance by @tomanagle in https://github.com/buildkite/agent/pull/4556
* Reject `--append` fetches with `BUILDKITE_COMMIT=HEAD` by @ss1909 in https://github.com/buildkite/agent/pull/4608
* Respect `BUILDKITE_SKIP_CHECKOUT` during pipeline upload by @CerealBoy in https://github.com/buildkite/agent/pull/4609

##### 🔧 Changed
* Let Buildkite control ping-stream lifetimes by @moskyb in https://github.com/buildkite/agent/pull/4614 + https://github.com/buildkite/agent/pull/4611
* Spread registration retries with exponential backoff and jitter by @ss1909 in https://github.com/buildkite/agent/pull/4597
* De-emphasise cache housekeeping logs by @wolfeidau in https://github.com/buildkite/agent/pull/4606

##### 🏠 Internal
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4585, https://github.com/buildkite/agent/pull/4598, https://github.com/buildkite/agent/pull/4599 and https://github.com/buildkite/agent/pull/4600

#### New Contributors
* @tomanagle made their first contribution in https://github.com/buildkite/agent/pull/4556

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.9.0...v4.10.0

</details>


## [v7.10.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.10.0) (2026-10-30)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.9.2...v7.10.0)

### Added
- Gate Windows launches on successful bootstrap with `WindowsLaunchTimeout` (15 minutes); allow 30 minutes for stack creation [#1965](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1965) (@petetomasik).

### Changed
- Update Buildkite agent from v4.8.1 to v4.9.0 [#1982](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1982) (@renovate[bot]).

### Fixed
- Fix Windows log retention and improve bootstrap failure logs [#1965](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1965) (@petetomasik).
- Allow CloudFormation service roles to manage tagged SSM parameters [#1968](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1968) (@scadu).

### Internal
- Enable SSM access during Windows AMI builds [#1942](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1942) (@wolfeidau).
- Speed up Windows stack tests and check the agent's NSSM exit policy [#1970](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1970), [#1972](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1972) (@petetomasik).
- Clean up abandoned test stacks weekly, with dry-run support and disposable-stack tags [#1968](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1968) (@scadu).
- Update changelogs for v7.9.2 and v6.71.9 [#1969](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1969), [#1973](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1973) (@scadu).

Windows upgrades require the matching AMI; custom instance roles need `autoscaling:CompleteLifecycleAction` for the stack's Auto Scaling group.

<details>
<summary><h3>Agent Changelog (v4.9.0)</h3></summary>

### [v4.9.0](https://github.com/buildkite/agent/releases/tag/v4.9.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### ✨ Added
* Add `buildkite-agent cache restore --download-timeout` to limit download time across selected caches by @buildkate in https://github.com/buildkite/agent/pull/4533
##### 🐛 Fixed
* Embed fallback root certificates so the agent can verify TLS on hosts without system certificates by @zhming0 in https://github.com/buildkite/agent/pull/4571
* Clean up temporary downloads when `buildkite-agent cache restore` receives SIGINT or SIGTERM by @buildkate in https://github.com/buildkite/agent/pull/4569
* Honor `Retry-After` when `buildkite-agent oidc request-token` retries a request by @CerealBoy in https://github.com/buildkite/agent/pull/4590
* Request JSON API responses to avoid parsing HTML error pages by @moskyb in https://github.com/buildkite/agent/pull/4593
* Avoid slow checks for missing commits in partial clones when skipping fetches for existing commits or using Git mirrors by @zhming0 in https://github.com/buildkite/agent/pull/4594
##### 🏠 Internal
* Update osc7501 to v0.3.0 under the Buildkite organization by @wolfeidau in https://github.com/buildkite/agent/pull/4566
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4573 and https://github.com/buildkite/agent/pull/4574
* Keep agent tracing from delaying stable release jobs by @lucaswilric in https://github.com/buildkite/agent/pull/4532

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.8.1...v4.9.0

</details>


## [v6.71.9](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.9) (2026-10-29)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.8...v6.71.9)

### Security
- Refresh the Amazon Linux 2023 AMIs with `libbrotli-1.1.0-1.amzn2023.0.2`, fixing [CVE-2026-111497](https://alas.aws.amazon.com/AL2023/ALAS2023-2026-3334.html) on AMD64 and ARM64.

### Fixed
- Keep healthy Linux instances running at `MinSize` after an ordinary clean agent exit, restarting the agent on the existing instance instead of replacing it. Maximum-uptime, terminate-after-job, scaler-drain, and lifecycle-termination paths still replace instances [#1966](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1966) (@omehegan).

## [v7.9.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.9.2) (2026-10-28)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.9.1...v7.9.2)

### Security
- Refresh the Amazon Linux 2023 AMIs with `libbrotli-1.1.0-1.amzn2023.0.2`, fixing [CVE-2026-111497](https://alas.aws.amazon.com/AL2023/ALAS2023-2026-3334.html) on AMD64 and ARM64.

### Fixed
- Fix instance-storage setup to preserve existing filesystems and RAID arrays, avoid duplicate mounts, and handle NVMe renumbering. Also fix stack-helper arguments and support published templates through `TEMPLATE_URL` [#1830](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1830) (@wolfeidau).
- Fix disabling the ECR plugin also disabling the secrets plugin on Linux and Windows [#1936](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1936) (@RaphaelFakhri).

### Internal
- Clean up abandoned Packer builders during builds and weekly AMI cleanup, bound provisioning waits, and retain service roles until test stacks are deleted [#1914](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1914) (@scadu).
- Use c8a builders for Windows AMIs and faster builder storage without changing the output AMI's storage defaults [#1967](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1967) (@scadu).
- Update changelog for v7.9.1 [#1964](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1964) (@scadu).


## [v7.9.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.9.1) (2026-10-23)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.9.0...v7.9.1)

### Changed
- Update the stable Buildkite agent from v4.8.0 to v4.8.1 [#1963](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1963) (@renovate[bot]).

### Internal
- Update changelog for v7.9.0 [#1962](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1962) (@scadu).

<details>
<summary><h3>Agent Changelog (v4.8.1)</h3></summary>

### [v4.8.1](https://github.com/buildkite/agent/releases/tag/v4.8.1)

#### What's Changed
##### 🐛 Fixed
* Report the terminating signal instead of exit status -1 in hook and command status records by @wolfeidau in https://github.com/buildkite/agent/pull/4563
* Allow Kubernetes jobs with only the Kubernetes plugin to run when plugins are disabled by @pujitha24 in https://github.com/buildkite/agent/pull/4528
* Remove outdated availability notices from `buildkite-agent cache save` and `cache restore` help by @buildkate in https://github.com/buildkite/agent/pull/4564

#### New Contributors
* @pujitha24 made their first contribution in https://github.com/buildkite/agent/pull/4528

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.8.0...v4.8.1

</details>


## [v7.9.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.9.0) (2026-10-22)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.8.0...v7.9.0)

### Changed
- Update the stable Buildkite agent from v4.7.0 to v4.8.0 [#1940](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1940) (@renovate[bot]).
- Update the Buildkite agent scaler from v1.16.0 to v1.16.1 [#1948](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1948) (@renovate[bot]).
- Update AWS CLI to v2.38.4 and Session Manager plugin to v1.2.896.0 [#1952](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1952), [#1951](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1951) (@renovate[bot]).
- Update Docker Compose to v5.6.1 and Buildx to v0.38.1 [#1953](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1953), [#1955](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1955) (@renovate[bot]).
- Update Linux binfmt emulation to qemu-v10.2.3-68 [#1957](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1957) (@renovate[bot]).
- Update lifecycled to v3.7.0 [#1954](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1954) (@renovate[bot]).
- Update Git for Windows to v2.56.0 [#1956](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1956) (@renovate[bot]).
- Update bundled S3 secrets hooks and helper to v2.9.1 [#1958](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1958) (@scadu).
- Update bundled ECR plugin to v2.12.0 and Docker login plugin to v3.1.0 [#1961](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1961), [#1960](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1960) (@renovate[bot]).

### Fixed
- Fix Windows CA bundle sanitization and checks for Git 2.56's native layout, check the separate MSYS CA bundle, and discover Git's native binary directory for PATH [#1959](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1959) (@scadu).

### Internal
- Automate bundled plugin updates with Renovate and document manual S3 secrets updates [#1958](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1958) (@scadu).
- Update the Go toolchain to v1.27.3 [#1950](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1950) (@renovate[bot]).
- Update CI plugins aws-assume-role-with-web-identity to v1.8.1 and docker-compose to v5.16.0 [#1947](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1947), [#1953](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1953) (@renovate[bot]).
- Update changelogs for v7.8.0 and v6.71.8 [#1945](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1945), [#1946](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1946) (@scadu).

<details>
<summary><h3>Agent Changelog (v4.8.0)</h3></summary>

### [v4.8.0](https://github.com/buildkite/agent/releases/tag/v4.8.0)

#### What's Changed
##### ✨ Added
* Add the `program-status` experiment to show program status in job logs and report job and upload progress by @wolfeidau in https://github.com/buildkite/agent/pull/4534
##### 🔧 Changed
* Upgrade to Go 1.27.3: macOS binaries now require macOS 13 or later; big-endian Linux `ppc64` binaries require ELFv2 support (kernel 3.13 or a compatible backport). `ppc64le` is unaffected by @isaacsu in https://github.com/buildkite/agent/pull/4559
##### 🏠 Internal
* Check cancellation results in integration tests by @isaacsu in https://github.com/buildkite/agent/pull/4558
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4557

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.7.0...v4.8.0

</details>


## [v6.71.8](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.8) (2026-10-21)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.7...v6.71.8)

### Security
- Remediate compromised eMudhra certificate chains in Linux and Windows image trust stores, including the separate AWS CLI and Git for Windows CA bundles [#1944](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1944) (@scadu).

### Changed
- Update the stable Buildkite agent from v3.138.1 to v3.138.2 [#1944](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1944) (@scadu).

### Fixed
- Fix Windows image reboot and WinRM provisioning races, and validate Docker before publishing the base image [#1944](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1944) (@scadu).

<details>
<summary><h3>Agent Changelog (v3.138.2)</h3></summary>

### [v3.138.2](https://github.com/buildkite/agent/releases/tag/v3.138.2)

#### Important security update

**Upgrade to v3.138.2 promptly.** This release addresses [compromised eMudhra certificate chains](https://emudhra.we-have-a-problem.com/) (CVE-2026-111943) by building the agent with Go 1.26.10, which rejects the affected chains, including alternate cross-signed paths.

Installing the updated agent is required to receive this protection. It doesn't update OS, container or custom trust stores, or protect external tools run by jobs; remediate those separately.

#### What's Changed
##### 🔒 Security
* Reject compromised eMudhra certificate chains (CVE-2026-111943) by building with Go 1.26.10 by @moskyb in https://github.com/buildkite/agent/pull/4551
* Prevent artifact downloads escaping their destination through directory symlinks, unless the `allow-artifact-path-traversal` experiment is enabled by @isaacsu in https://github.com/buildkite/agent/pull/4548
* Update `github.com/lestrrat-go/jwx/v3` to 3.3.0 to fix JSON member-name escaping (GHSA-4cf7-xm37-g63h) by @dependabot[bot] in https://github.com/buildkite/agent/pull/4366
* Update `github.com/klauspost/compress` to fix a zstd decoder crash on crafted input ([GHSA-fpmh-frq8-7rj8](https://github.com/klauspost/compress/security/advisories/GHSA-fpmh-frq8-7rj8)) by @dependabot[bot] in https://github.com/buildkite/agent/pull/4345
##### 🏠 Internal
* Replace deprecated HTTP/2 transport configuration to unblock dependency upgrades by @isaacsu in https://github.com/buildkite/agent/pull/4547
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4301, https://github.com/buildkite/agent/pull/4392, https://github.com/buildkite/agent/pull/4391, https://github.com/buildkite/agent/pull/4365, https://github.com/buildkite/agent/pull/4543, https://github.com/buildkite/agent/pull/4393 and https://github.com/buildkite/agent/pull/4549

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.138.1...v3.138.2

</details>

## [v7.8.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.8.0) (2026-10-21)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.7.0...v7.8.0)

### Security
- Remediate compromised eMudhra certificate chains in Linux and Windows image trust stores, including the separate AWS CLI and Git for Windows CA bundles [#1939](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1939) (@omehegan).

### Changed
- Update the stable Buildkite agent from v4.6.0 to v4.7.0 [#1939](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1939) (@omehegan).

### Fixed
- Fix Windows image reboot and WinRM provisioning races, and validate Docker before publishing the base image [#1941](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1941) (@omehegan).

### Internal
- Update changelogs for v7.7.0 and v6.71.7 [#1933](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1933), [#1934](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1934) (@scadu).

<details>
<summary><h3>Agent Changelog (v4.7.0)</h3></summary>

### [v4.7.0](https://github.com/buildkite/agent/releases/tag/v4.7.0)

#### Important security update

**Upgrade to v4.7.0 promptly.** This release addresses [compromised eMudhra certificate chains](https://emudhra.we-have-a-problem.com/) (CVE-2026-111943) by building the agent with Go 1.26.10, which rejects the affected chains, including alternate cross-signed paths.

Installing the updated agent is required to receive this protection. It doesn't update OS, container or custom trust stores, or protect external tools run by jobs; remediate those separately.

#### What's Changed
##### 🔒 Security
* Reject compromised eMudhra certificate chains (CVE-2026-111943) by building with Go 1.26.10 by @duckalini in https://github.com/buildkite/agent/pull/4550
* Prevent artifact downloads escaping their destination through directory symlinks by @isaacsu in https://github.com/buildkite/agent/pull/4541
* Add opt-in `--git-commit-verification=fail-closed` to reject checkouts when commit verification can't succeed by @dahtey-bk in https://github.com/buildkite/agent/pull/4530
* Protect `GIT_ALLOW_PROTOCOL` when `--protect-dangerous-git-environment-variables` is enabled and list the protected variables in help by @moskyb in https://github.com/buildkite/agent/pull/4527
##### 🐛 Fixed
* Redact secrets containing apostrophes in `buildkite-agent secret get --format env` output in build logs by @isaacsu in https://github.com/buildkite/agent/pull/4531
* Honour the agent's `BUILDKITE_CAPTURE_AGENT_ERRORS` setting when it's protected from job overrides by @123sarahj123 in https://github.com/buildkite/agent/pull/4524
##### 🔧 Changed
* Show the `cache` command in `buildkite-agent --help` by @ss1909 in https://github.com/buildkite/agent/pull/4482
##### 🏠 Internal
* Replace deprecated HTTP/2 transport configuration by @isaacsu in https://github.com/buildkite/agent/pull/4542
* Add a pipeline to close stale issues and PRs by @moskyb in https://github.com/buildkite/agent/pull/4544
* Run stale issue and PR cleanup on elastic runners by @moskyb in https://github.com/buildkite/agent/pull/4546
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4536, https://github.com/buildkite/agent/pull/4535, https://github.com/buildkite/agent/pull/4419, https://github.com/buildkite/agent/pull/4537, https://github.com/buildkite/agent/pull/4447, https://github.com/buildkite/agent/pull/4545, https://github.com/buildkite/agent/pull/4504, https://github.com/buildkite/agent/pull/4505, https://github.com/buildkite/agent/pull/4540 and https://github.com/buildkite/agent/pull/4416

#### New Contributors
* @dahtey-bk made their first contribution in https://github.com/buildkite/agent/pull/4530

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.6.0...v4.7.0

</details>


## [v6.71.7](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.7) (2026-10-16)

### What's Changed
* Update v6 default agent to v3.138.1 by @scadu in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1932


**Full Changelog**: https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.6...v6.71.7

<details>
<summary><h3>Agent Changelog (v3.138.1)</h3></summary>

### [v3.138.1](https://github.com/buildkite/agent/releases/tag/v3.138.1)

#### What's Changed
##### 🔒 Security
* Stop running git hooks from shared mirrors when the agent updates them with `git-mirrors-path` set by @isaacsu in https://github.com/buildkite/agent/pull/4520
##### 🐛 Fixed
* Stop leaking `BUILDKITE_JOB_LOG_TMPFILE` between jobs when `--enable-job-log-tmpfile` is used with `--spawn` by @isaacsu in https://github.com/buildkite/agent/pull/4491
* Prevent possible Windows agent crashes when a job is terminated more than once by @moskyb in https://github.com/buildkite/agent/pull/4431
##### 🏠 Internal
* Various internal CI and release tooling changes by @moskyb in https://github.com/buildkite/agent/pull/4431, https://github.com/buildkite/agent/pull/4430 and https://github.com/buildkite/agent/pull/4455
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4298, https://github.com/buildkite/agent/pull/4335, https://github.com/buildkite/agent/pull/4389, https://github.com/buildkite/agent/pull/4362, https://github.com/buildkite/agent/pull/4508 and https://github.com/buildkite/agent/pull/4509


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.138.0...v3.138.1

</details>


## [v7.7.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.7.0) (2026-10-16)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.6.0...v7.7.0)

### Changed
- Update buildkite-agent to v4.6.0 [#1931](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1931) (@renovate[bot])
- Start the CloudWatch agent on boot on Windows [#1930](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1930) (@petetomasik)

### Fixed
- Stop restarting the Windows agent after it exits [#1924](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1924) (@petetomasik)
- Retry transient errors before terminating without decrement [#1929](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1929) (@petetomasik)
- Log the Windows shutdown fallback result and ship Windows instance logs to CloudWatch [#1930](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1930) (@petetomasik)

### Internal
- Update changelog for v7.6.0 [#1928](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1928) (@scadu)

<details>
<summary><h3>Agent Changelog (v4.6.0)</h3></summary>

### [v4.6.0](https://github.com/buildkite/agent/releases/tag/v4.6.0)

#### What's Changed
##### 🔒 Security
* Stop running Git hooks from shared mirrors when `git-mirrors-path` is set, so anyone who can write to a mirror can't run code in the next job that updates it. Hooks put in a mirror on purpose no longer run by @isaacsu in https://github.com/buildkite/agent/pull/4501
##### ✨ Added
Job errors are an experimental feature that's only enabled for Buildkite's own pipelines. It isn't available to other organizations, and it may change or be removed.

* Report failed local Git commands in the default checkout as job errors when a step sets `BUILDKITE_CAPTURE_GIT_ERRORS: "true"` by @pinzonjulian in https://github.com/buildkite/agent/pull/4486
* Report failed Git fetches and clones as job errors, with codes for missing refs, rejected credentials and network failures by @pinzonjulian in https://github.com/buildkite/agent/pull/4487
* Report checkout failures outside Git commands as job errors, such as checkout and lock timeouts, invalid refs and a missing `git-lfs` by @pinzonjulian in https://github.com/buildkite/agent/pull/4488
* Add the experimental `BUILDKITE_CAPTURE_AGENT_ERRORS` opt-in for reporting failures the agent observes as job errors, and warn when the experimental `buildkite-agent job capture-error` is given a code starting with the reserved `buildkite.` prefix by @pinzonjulian in https://github.com/buildkite/agent/pull/4464
* Report failed hooks as job errors, with the end of their output by @pinzonjulian in https://github.com/buildkite/agent/pull/4469
* Report failed commands as job errors, with the end of their output by @pinzonjulian in https://github.com/buildkite/agent/pull/4470
* Report secret and plugin failures as job errors by @pinzonjulian in https://github.com/buildkite/agent/pull/4471
* Report failed pipeline uploads, secret and OIDC token requests, and Git credential lookups as job errors by @pinzonjulian in https://github.com/buildkite/agent/pull/4472
* Report failed artifact uploads and downloads, and cache saves and restores, as job errors by @pinzonjulian in https://github.com/buildkite/agent/pull/4473
* Report why the agent refused a job as a job error, such as a signature that doesn't verify or a value an allowlist refuses, and report Kubernetes containers that never connect or are lost by @pinzonjulian in https://github.com/buildkite/agent/pull/4474
##### 🐛 Fixed
* Correct the `--cancel-cleanup-timeout` help text: it gives a stopping agent time to upload the job log, not artifacts by @scadu in https://github.com/buildkite/agent/pull/4514
##### 🔧 Changed
* Stop sending experimental `buildkite-agent job capture-error` reports for a job once Buildkite refuses one because the job's error quota is full or error capture isn't available by @123sarahj123 in https://github.com/buildkite/agent/pull/4497
##### 🏠 Internal
* Treat breaking experimental surface as a minor release change by @moskyb in https://github.com/buildkite/agent/pull/4517


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.5.0...v4.6.0

</details>


## [v7.6.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.6.0) (2026-10-15)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.5.0...v7.6.0)

### Changed
- Update buildkite-agent to v4.5.0 [#1927](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1927) (@renovate[bot])
- Update module golang.org/x/sync to v0.24.0 [#1919](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1919) (@renovate[bot])

### Internal
- Add missing v7.4.0 bundled-tool entries to changelog [#1926](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1926) (@scadu)
- Add release notes for v7.5.0, backfill v7.4.0 [#1925](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1925) (@scadu)

<details>
<summary><h3>Agent Changelog (v4.5.0)</h3></summary>

### [v4.5.0](https://github.com/buildkite/agent/releases/tag/v4.5.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### 🔒 Security
* Add `--protected-environment-variables` and `--protect-dangerous-git-environment-variables` to stop jobs from setting chosen environment variables, such as `GIT_SSH_COMMAND` by @moskyb in https://github.com/buildkite/agent/pull/4503
* Check out plugins pinned to a full commit SHA at that commit, even when a branch has the same name by @jasonwbarnett in https://github.com/buildkite/agent/pull/4458
* Apply plugin and repository allowlists to job environment variables regardless of case on Windows, and refuse jobs with names that only differ by case by @moskyb in https://github.com/buildkite/agent/pull/4498
* Mask URL credentials and query strings in errors captured with `buildkite-agent job capture-error` by @pinzonjulian in https://github.com/buildkite/agent/pull/4485
##### 🐛 Fixed
* Always download `buildkite-agent cache restore` archives inside the restore's temporary directory by @jamiemonserrate in https://github.com/buildkite/agent/pull/4440
* Check the repository against `--allowed-repositories` before checkout starts by @jamiemonserrate in https://github.com/buildkite/agent/pull/4439
* Fix fetching branches with quotes in their names when `BUILDKITE_COMMIT` is `HEAD` by @isaacsu in https://github.com/buildkite/agent/pull/4512
* Build the branch rather than a tag with the same name when `BUILDKITE_COMMIT` is `HEAD` by @isaacsu in https://github.com/buildkite/agent/pull/4513
##### 🔧 Changed
* Remove `--context` from `buildkite-agent job capture-error`; put all important details in `--message` instead by @pinzonjulian in https://github.com/buildkite/agent/pull/4478
* Truncate messages captured with `buildkite-agent job capture-error` to 1,000 characters by @123sarahj123 in https://github.com/buildkite/agent/pull/4465
##### 🏠 Internal
* Tell robot reviewers how to check release PRs by @moskyb in https://github.com/buildkite/agent/pull/4461
* Tell agents how to label PRs by @moskyb in https://github.com/buildkite/agent/pull/4499
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4506 and https://github.com/buildkite/agent/pull/4510

#### New Contributors
* @pinzonjulian made their first contribution in https://github.com/buildkite/agent/pull/4478

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.4.0...v4.5.0

</details>


## [v7.5.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.5.0) (2026-10-13)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.4.0...v7.5.0)

### Changed
- Bump s3 secrets helper to 2.9.0 [#1922](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1922) (@scadu)
- Update module golang.org/x/sys to v0.49.0 [#1920](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1920) (@renovate[bot])
- Update go toolchain directive to v1.27.2 [#1917](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1917) (@renovate[bot])
- Update golang Docker tag to v1.27 [#1918](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1918) (@renovate[bot])
- Update buildkite/buildkite-agent-scaler to v1.16.0 [#1916](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1916) (@renovate[bot])
- Update buildkite-agent to v4.4.0 [#1915](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1915) (@renovate[bot])

### Internal
- Add v7 support policy banner to README [#1913](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1913) (@petetomasik)
- Fix release steps being skipped by change filtering [#1887](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1887) (@scadu)

<details>
<summary><h3>Agent Changelog (v4.4.0)</h3></summary>

### [v4.4.0](https://github.com/buildkite/agent/releases/tag/v4.4.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### 🐛 Fixed
* Stop leaking `BUILDKITE_JOB_LOG_TMPFILE` between jobs when `enable-job-log-tmpfile` is set and the agent runs with `--spawn` by @isaacsu in https://github.com/buildkite/agent/pull/4484
* Treat Windows paths such as `C:\tools\runner.exe` as absolute when resolving commands by @tomowatt in https://github.com/buildkite/agent/pull/4382
##### 🔧 Changed
* Redact Buildkite tokens by prefix in errors reported by the experimental `buildkite-agent job capture-error` by @123sarahj123 in https://github.com/buildkite/agent/pull/4468
* Show the `buildkite-agent cache exec` restore report inside the replay or run group, instead of in a separate group by @ss1909 in https://github.com/buildkite/agent/pull/4483
* Explain how to fix `buildkite-agent cache save` and `cache restore` on hosted agents when they run inside a Docker plugin container by @buildkate in https://github.com/buildkite/agent/pull/4492
##### 🏠 Internal
* Remove repository docs that duplicate the public docs site by @zhming0 in https://github.com/buildkite/agent/pull/4467
* Move Git LFS fetch and checkout helpers into git_lfs.go by @zhming0 in https://github.com/buildkite/agent/pull/4493
* Move finishMirrorUpdate into checkout_mirror.go by @zhming0 in https://github.com/buildkite/agent/pull/4494


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.3.0...v4.4.0

</details>


## [v7.4.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.4.0) (2026-10-08)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.3.0...v7.4.0)

### Changed
- Update buildkite-agent to v4.3.0 [#1911](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1911) (@renovate[bot])
- Update Git for Windows to v2.55.0 [#1910](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1910) (@renovate[bot])
- Update Docker Compose to v5.6.0 [#1909](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1909) (@renovate[bot])
- Update aws-cli to v2.37.10 [#1907](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1907) (@renovate[bot])

### Internal
- Combine Agent release notes into one changelog section [#1912](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1912) (@scadu)

<details>
<summary><h3>Agent Changelog (v4.3.0)</h3></summary>

### [v4.3.0](https://github.com/buildkite/agent/releases/tag/v4.3.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### ✨ Added
* Add `--git-mirrors-lfs-cache` (off by default) to cache Git LFS objects in Git mirrors, so checkouts on the same host don't download them again by @zhming0 in https://github.com/buildkite/agent/pull/4408
##### 🐛 Fixed
* Stop cache invalidation from deleting a cache entry that another job has just saved again by @ss1909 in https://github.com/buildkite/agent/pull/4442
##### 🔧 Changed
* Title replayed output "Cache exec saved" instead of "Cache hit saved" when `buildkite-agent cache exec` skips a command by @ss1909 in https://github.com/buildkite/agent/pull/4462
* Skip the upload in `buildkite-agent cache save` when the cache store already has an identical archive by @buildkate in https://github.com/buildkite/agent/pull/4463
##### 🏠 Internal
* Speed up release jobs by building the release tools image once per build by @moskyb in https://github.com/buildkite/agent/pull/4457


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.2.1...v4.3.0

</details>


## [v7.3.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.3.0) (2026-10-07)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.2.0...v7.3.0)

### Changed
- Update buildkite-agent to v4.2.1 [#1903](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1903) (@renovate[bot])

### Internal
- Update changelog with v7.2.0 [#1901](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1901) (@scadu)

<details>
<summary><h3>Agent Changelog (v4.2.0–v4.2.1)</h3></summary>

### [v4.2.1](https://github.com/buildkite/agent/releases/tag/v4.2.1)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### ✨ Added
* Show warnings sent by Buildkite, such as agent version support notices, at startup and in job logs by @moskyb in https://github.com/buildkite/agent/pull/4452
* Add `buildkite-agent cache exec` to skip a command when its result is already cached by @ss1909 in https://github.com/buildkite/agent/pull/4436
##### 🐛 Fixed
* Run repository hooks from the job's working directory, so monorepos can keep hooks in subdirectories by @jamiemonserrate in https://github.com/buildkite/agent/pull/4441
##### 🏠 Internal
* Stop publishing releases from the 2022 deploytools image by @moskyb in https://github.com/buildkite/agent/pull/4454
* Fix copying release binaries to /latest after the move to aws-cli v2 by @moskyb in https://github.com/buildkite/agent/pull/4456


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.2.0...v4.2.1

### [v4.2.0](https://github.com/buildkite/agent/releases/tag/v4.2.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### ✨ Added
* Add `--git-fetch-base-branch` (`BUILDKITE_GIT_FETCH_BASE_BRANCH`) to fetch the base branch during checkout, so commands in the job diff against its current tip by @jasonwbarnett in https://github.com/buildkite/agent/pull/4285
##### 🏠 Internal
* Dependency updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4444 and https://github.com/buildkite/agent/pull/4450
* Trigger agent overlay images from stable releases by @buildkate in https://github.com/buildkite/agent/pull/4443

#### New Contributors
* @jasonwbarnett made their first contribution in https://github.com/buildkite/agent/pull/4285

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.1.0...v4.2.0

</details>



## [Unreleased]

## [v7.2.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.2.0) (2026-10-01)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.1.0...v7.2.0)

### Changed
- Update the bundled Linux and Windows Agents from v4.0.8 to v4.1.0. This includes Agent v4.0.9, which redacts Buildkite tokens by prefix in job logs, and fixes intermittent Windows crashes caused by process handles being closed twice [#1900](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1900).

### Fixed
- Fix the Linux instance termination fallback that keeps desired capacity. It now passes `--no-should-decrement-desired-capacity`, so the AWS CLI no longer rejects the request and the Auto Scaling group replaces the instance [#1899](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1899).

<details>
<summary><h3>Agent Changelog (v4.0.9–v4.1.0)</h3></summary>

### [v4.1.0](https://github.com/buildkite/agent/releases/tag/v4.1.0)

<!-- Release notes generated using configuration in .github/release.yml at main -->

#### What's Changed
##### 🐛 Fixed
* Fix intermittent Windows crashes caused by process handles being closed twice by @moskyb in https://github.com/buildkite/agent/pull/4432
##### 🔧 Changed
* Report cache save and restore timings and sizes to Buildkite when `buildkite-agent cache save` and `buildkite-agent cache restore` complete by @buildkate in https://github.com/buildkite/agent/pull/4434
* Add `buildkite.commit`, `buildkite.pull_request` and `buildkite.build_author` tracing attributes to job spans and OpenTelemetry resource attributes by @silesky in https://github.com/buildkite/agent/pull/4435
##### 🏠 Internal
* Source release notes from release PR description by @moskyb in https://github.com/buildkite/agent/pull/4429
* Check backports against the v3 backport policy by @moskyb in https://github.com/buildkite/agent/pull/4433

#### New Contributors
* @silesky made their first contribution in https://github.com/buildkite/agent/pull/4435

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.9...v4.1.0

### [v4.0.9](https://github.com/buildkite/agent/releases/tag/v4.0.9)

<!-- Release notes generated using configuration in .github/release.yml at cd9a22c5d61ba439698c843527fe4e6ea6dbdae7 -->

#### What's Changed
##### 🔒 Security
* A-1975: Redact Buildkite tokens by prefix in job logs by @zhming0 in https://github.com/buildkite/agent/pull/4425
##### 🐛 Fixed
* A-1915: Close the job log tmpfile once the job is done, not when the process exits by @zhming0 in https://github.com/buildkite/agent/pull/4422
##### 🏠 Internal
* Make the release skill use semver more effectively by @moskyb in https://github.com/buildkite/agent/pull/4428


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.8...v4.0.9

</details>

## [v7.1.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.1.0) (2026-09-29)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v7.0.0...v7.1.0)

### Added
- Shut down Linux instances when the Agent stops responding for three minutes or its service fails, allowing the Auto Scaling group to replace them [#1895](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1895).

### Changed
- Update the bundled Linux and Windows Agents from v4.0.3 to v4.0.8 [#1883](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1883) [#1896](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1896).
- Update buildkite-agent-scaler from v1.13.0 to v1.15.0. Scale-in cooldowns now survive Lambda cold starts, preventing overlapping invocations from dispatching duplicate scale-ins [#1897](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1897).

### Fixed
- Retry transient EC2 metadata failures instead of exiting after the first attempt [#1889](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1889).

### New Contributors
- @kurigashvili-benchling made their first contribution in [#1889](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1889).

<details>
<summary><h3>Agent Changelog (v4.0.4–v4.0.8)</h3></summary>

### [v4.0.8](https://github.com/buildkite/agent/releases/tag/v4.0.8)

<!-- Release notes generated using configuration in .github/release.yml at 8ba2456fdd43a2908725b7e8a7095aa5682a27e2 -->

#### What's Changed
##### 🔒 Security
* Bump go-pipeline to v0.18.1 by @blaknite in https://github.com/buildkite/agent/pull/4413
##### 🐛 Fixed
* Redact captured job errors using the job’s registered secrets by @123sarahj123 in https://github.com/buildkite/agent/pull/4409
* Fix agent API leader ping leak with runaway file descriptors by @valkum in https://github.com/buildkite/agent/pull/4411
##### 🔧 Changed
* Enable capture-error without an experiment flag by @hannahcancode in https://github.com/buildkite/agent/pull/4423
##### 🏠 Internal
* build(deps): bump github.com/urfave/cli/v3 from 3.12.0 to 3.13.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4414
* build(deps): bump cloud.google.com/go/compute/metadata from 0.9.1 to 0.10.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4418
* build(deps): bump cloud.google.com/go/kms from 1.34.0 to 1.35.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4417

#### New Contributors
* @valkum made their first contribution in https://github.com/buildkite/agent/pull/4411

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.7...v4.0.8

### [v4.0.7](https://github.com/buildkite/agent/releases/tag/v4.0.7)

<!-- Release notes generated using configuration in .github/release.yml at 06c2ff1b72e10967271fc63eebefb43da441beda -->

#### What's Changed
##### ✨ Added
* Show cache restore keys, scopes, and policy outcomes in build logs by @ss1909 in https://github.com/buildkite/agent/pull/4401
* Support provider-specific Git usernames for repository credentials by @sj26 in https://github.com/buildkite/agent/pull/4376
##### 🐛 Fixed
* Preserve Linux mount points during cache restore by @ss1909 in https://github.com/buildkite/agent/pull/4404
* Explain cache cleanup failures on shared targets by @ss1909 in https://github.com/buildkite/agent/pull/4405
##### 🏠 Internal
* A-1899: add regression tests for annotation body whitespace preservation by @zhming0 in https://github.com/buildkite/agent/pull/4407


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.6...v4.0.7

### [v4.0.6](https://github.com/buildkite/agent/releases/tag/v4.0.6)

<!-- Release notes generated using configuration in .github/release.yml at 1c05d7686fb55bc166b75dd61e36e004fbc6c269 -->

#### What's Changed
##### 🐛 Fixed
* A-1869: Mask username-only Git tokens in logs and spans by @zhming0 in https://github.com/buildkite/agent/pull/4400
##### 🏠 Internal
* Add experimental job error capture by @hannahcancode in https://github.com/buildkite/agent/pull/4399


**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.5...v4.0.6

### [v4.0.5](https://github.com/buildkite/agent/releases/tag/v4.0.5)

<!-- Release notes generated using configuration in .github/release.yml at fd8331c7689af67576a5977d312ecf57053b6630 -->

#### What's Changed
##### 🐛 Fixed
* SUP-8144: Fix Windows SSH key path corruption in GIT_SSH_COMMAND by @tomowatt in https://github.com/buildkite/agent/pull/4381
* fix(cache): regenerate ZIP64 metadata when copying entries by @blaknite in https://github.com/buildkite/agent/pull/4377
##### 🏠 Internal
* Show promise-failure in job help by @123sarahj123 in https://github.com/buildkite/agent/pull/4387
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4388
* build(deps): bump github.com/urfave/cli/v3 from 3.11.0 to 3.12.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4398
* build(deps): bump cloud.google.com/go/kms from 1.33.0 to 1.34.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4396
* build(deps): bump github.com/dustin/go-humanize from 1.0.1 to 1.1.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4397
* build(deps): bump connectrpc.com/connect from 1.20.0 to 1.21.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4369
* build(deps): bump cloud.google.com/go/compute/metadata from 0.9.0 to 0.9.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4395
* Fix hidden subcommands appearing in help by @hannahcancode in https://github.com/buildkite/agent/pull/4386
* Guide AI agents to use private repository for staff docs PRs by @karensawrey in https://github.com/buildkite/agent/pull/4353

#### New Contributors
* @hannahcancode made their first contribution in https://github.com/buildkite/agent/pull/4386

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.4...v4.0.5

### [v4.0.4](https://github.com/buildkite/agent/releases/tag/v4.0.4)

<!-- Release notes generated using configuration in .github/release.yml at 4d7fee22c2c0d87cd5cef31afa02c439a0e781c7 -->

#### What's Changed
##### 🐛 Fixed
* Resolve relative submodule URLs for mirrors by @davido in https://github.com/buildkite/agent/pull/4287
* Avoid blob filtering sparse reference-mirror checkouts by @maschwenk in https://github.com/buildkite/agent/pull/4358
* Avoid SSH version warnings when SSH is not installed by @buildkate in https://github.com/buildkite/agent/pull/4379
* Set last hook exit status for unwrapped hooks by @francoiscampbell in https://github.com/buildkite/agent/pull/4286
##### 🏠 Internal
* Remove the agent xgboost metadata experiment by @pda in https://github.com/buildkite/agent/pull/4357
* build(deps): bump the container-images group across 2 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4361
* build(deps): bump github.com/lestrrat-go/jwx/v3 from 3.2.0 to 3.3.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4368
* build(deps): bump the cloud-providers group with 10 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4367

#### New Contributors
* @davido made their first contribution in https://github.com/buildkite/agent/pull/4287
* @maschwenk made their first contribution in https://github.com/buildkite/agent/pull/4358

**Full Changelog**: https://github.com/buildkite/agent/compare/v4.0.3...v4.0.4

</details>

## [v7.0.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v7.0.0) (2026-09-18)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.4...v7.0.0)

> **Breaking changes:** Stack v7 uses Buildkite Agent v4 and removes Agent v3 support. Before upgrading, review the [v7 upgrade guide](docs/upgrading-to-v7.md), especially if you use custom parameter files or `AgentEnvFileUrl`.

### Changed
- Upgrade the bundled Linux and Windows agents from v3.137.2 to v4.0.3 [#1879](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1879) (@scadu)
- Replace `BuildkiteAgentTracingBackend` with `BuildkiteAgentOpenTelemetryTracing`
- Replace `BuildkiteAgentCancelGracePeriod` and `BuildkiteAgentSignalGracePeriod` with `BuildkiteAgentCancelSignalTimeout` and `BuildkiteAgentCancelCleanupTimeout`. The default total cancellation time changes from 60 to 15 seconds on Linux and from 10 to 15 seconds on Windows.

### Removed
- Remove the `oldstable` release channel. Stay on stack v6 if you need Agent v3.
- Remove `BuildkiteAgentTimestampLines`; Agent v4 always emits ANSI timestamps.

## [v6.71.4](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.4) (2026-09-09)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.3...v6.71.4)

### Added
* Add r9g(d) instance family by @jaimebarriga in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1880

### Updated
* Update git-lfs/git-lfs to v3.8.0 by @renovate[bot] in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1869
* Update aws-cli to v2.36.37 by @renovate[bot] in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1872


### Internal
* Update changelog with v6.71.3 by @scadu in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1870
* Use canonical Ubuntu ports mirror for AMI builds by @scadu in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1871
* Update buildkite plugin aws-assume-role-with-web-identity to v1.7.0 by @renovate[bot] in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1873

## [v6.71.3](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.3) (2026-08-28)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.2...v6.71.3)

### Changed
- Update buildkite-agent to v3.137.2 [#1867](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1867) (@lizrabuya)

### Added
- Expose Elastic CI dangling instance settings [#1866](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1866) (@scadu)

### Internal
- Add changelog entry for v6.71.2 [#1865](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1865) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.137.2)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at b3b6ef6ce7d53ccb4e6c6cea3f02d8747bafb91d -->

## What's Changed
### 🐛 Fixed
* [Backport] [A-1755] Die cleanly when heartbeats fail by @moskyb in https://github.com/buildkite/agent/pull/4274
* [Backport] [A-1756] Apply request headers from streaming pings by @moskyb in https://github.com/buildkite/agent/pull/4275
### 🏠 Internal
* [Backport] Replace bk-cli-backed pipeline test with agent e2e tests by @ss1909 in https://github.com/buildkite/agent/pull/4277


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.137.1...v3.137.2
</details>



## [v6.71.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.2) (2026-08-25)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.1...v6.71.2)

### Added
- Feat: SUP-7653 Implement Git Mirror Seed [#1846](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1846) (@dahtey-bk)

### Changed
- Update buildkite-agent to v3.137.1 [#1863](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1863) (@buildkite-renovate-self-hosted[bot])

### Internal
- Add changelog for v6.71.1 [#1859](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1859) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.137.1)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 5e95881a9a6d2b751fbb320159d30ba0a9546a24 -->

## What's Changed
### 🐛 Fixed
* [Backport] Describe and retry undecodable API responses by @DrJosh9000 in https://github.com/buildkite/agent/pull/4242
* [Backport] PS-2073: Validate GitHub pull request merge heads by @SorchaAbel in https://github.com/buildkite/agent/pull/4253
* fix (Backport): Clarify error when GitHub PR merge refspec fetch fails by @ss1909 in https://github.com/buildkite/agent/pull/4255
### 🏠 Internal
* build(deps): bump buf.build/gen/go/bufbuild/protovalidate/protocolbuffers/go from 1.36.11-20260709200747-435963d16310.1 to 1.36.12-20260709200747-435963d16310.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4236
* build(deps): bump the cloud-providers group with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4235


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.137.0...v3.137.1
</details>



## [v6.71.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.1) (2026-08-11)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.71.0...v6.71.1)

### Changed
- Update buildkite-agent to v3.137.0 [#1858](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1858) (@renovate[bot])

### Internal
- Update changelog with v6.71.0 [#1856](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1856) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.137.0)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at d312b88564052a9742f6c50e008c07e5d6035511 -->

## What's Changed
### ✨ Added
* PB-2693: Use remote Git mirrors for pull request head builds (v3 backport) by @zhming0 in https://github.com/buildkite/agent/pull/4229
### 🏠 Internal
* build(deps): bump the cloud-providers group with 10 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4225
* build(deps): bump github.com/klauspost/compress from 1.19.1 to 1.19.2 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4226
* build(deps): bump ruby from `d9a5d26` to `c400c1e` in /.buildkite in the container-images group across 1 directory by @dependabot[bot] in https://github.com/buildkite/agent/pull/4221
* build(deps): bump the otel group across 1 directory with 13 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4222


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.136.3...v3.137.0
</details>
<details>
  <summary><h3>Agent Changelog (v3.136.3)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 22babd1ac8489b42c187483f75dfe9b90286be03 -->

## What's Changed
### 🔧 Changed
* feat(cache): namespace archive entries by anchor via a manifest (backport to v3) by @ss1909 in https://github.com/buildkite/agent/pull/4200
* A-1494: Verify cache checksum on restore (backport to v3) by @ss1909 in https://github.com/buildkite/agent/pull/4195


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.136.2...v3.136.3
</details>



## [v6.71.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.71.0) (2026-08-06)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.70.1...v6.71.0)

### Changed
- Update buildkite-agent to v3.136.2 [#1855](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1855) (@renovate[bot])
- Update buildkite-agent to v3.136.1 [#1853](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1853) (@renovate[bot])

### Internal
- Return to released goss binary [#1854](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1854) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.136.2)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 2d26d63db1fddefebf33c8594d99021c313ea6e6 -->

## What's Changed
### ✨ Added
* A-1641: Consume control-plane OTLP exporter configuration from registration by @lox in https://github.com/buildkite/agent/pull/4165
### 🐛 Fixed
* fix: Skip post-fetch mirror scan without URL by @pda in https://github.com/buildkite/agent/pull/4172
* fix: Backport #4179 warm mirror hit fix to v3 and release v3.136.2 by @pda in https://github.com/buildkite/agent/pull/4186
### 🏠 Internal
* fix: Restore local mirror warm-hit performance by @pda in https://github.com/buildkite/agent/pull/4171
* [Backport] e2e tests: Include job logs in agent logs by @DrJosh9000 in https://github.com/buildkite/agent/pull/4177
* build(deps): bump the cloud-providers group with 10 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4184
* Allow releases from diverged v3 history by @pda in https://github.com/buildkite/agent/pull/4188


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.136.0...v3.136.2
</details>
<details>
  <summary><h3>Agent Changelog (v3.136.1)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at cdf9bb8147241e7405ccf4d0fce4921b2be58030 -->

## What's Changed
### ✨ Added
* A-1641: Consume control-plane OTLP exporter configuration from registration by @lox in https://github.com/buildkite/agent/pull/4165
### 🏠 Internal
* fix: Restore local mirror warm-hit performance by @pda in https://github.com/buildkite/agent/pull/4171


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.136.0...v3.136.1
</details>
<details>
  <summary><h3>Agent Changelog (v3.136.0)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 5286a2e1fd0ca8ceb81cf1f0693f24007229e483 -->

## What's Changed
### ✨ Added
* feat: add non-cone mode support for sparse checkout by @lox in https://github.com/buildkite/agent/pull/4127
* Document step parallelism updates by @catkins in https://github.com/buildkite/agent/pull/3941
* A-1547: Add --job-context-dir to configure job coordination file locations by @zhming0 in https://github.com/buildkite/agent/pull/4142
* Add provider-neutral repository access credentials by @pda in https://github.com/buildkite/agent/pull/4152
* feat: Populate on-host mirrors from remote mirrors by @pda in https://github.com/buildkite/agent/pull/4161
* feat: Refresh reused checkouts from remote mirrors by @pda in https://github.com/buildkite/agent/pull/4162
* feat: Clone fresh checkouts from remote mirrors by @pda in https://github.com/buildkite/agent/pull/4163
### 🐛 Fixed
* Fix commit verification with non-default branches by @petetomasik in https://github.com/buildkite/agent/pull/4094
* A-1553: Restore OTel job attributes as resource attributes by @zhming0 in https://github.com/buildkite/agent/pull/4137
### 🔧 Changed
* SUP-6153: Warn instead of comment when submodule init is skipped for sparse checkout by @lizrabuya in https://github.com/buildkite/agent/pull/4143
* Honour cone mode on git older than 2.35 by @lox in https://github.com/buildkite/agent/pull/4130
### 🏠 Internal
* Add development environment setup instructions by @lox in https://github.com/buildkite/agent/pull/4129
* Upgrade to Go 1.26.5 by @DrJosh9000 in https://github.com/buildkite/agent/pull/4134
* build(deps): bump github.com/DataDog/dd-trace-go/v2 from 2.7.1 to 2.8.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4136
* build(deps): bump google.golang.org/grpc from 1.82.0 to 1.82.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4135
* Upgrade go-pipeline to v0.18.0, jwx to v3.2.0 by @DrJosh9000 in https://github.com/buildkite/agent/pull/4139
* Fix flaky TestIsStdinIsReadableWithAPipe by draining stdin in the test helper by @claude[bot] in https://github.com/buildkite/agent/pull/4140
* docs: Requirements and delivery plan for remote Git mirrors by @pda in https://github.com/buildkite/agent/pull/4158
* Bound Cmd.Wait so a leaked stdout/stderr pipe can't hang hooks by @claude[bot] in https://github.com/buildkite/agent/pull/4141
* feat: Add remote Git mirror foundations by @pda in https://github.com/buildkite/agent/pull/4160
* build(deps): bump the cloud-providers group with 11 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4167
* ci: Update Test Engine client to v3 by @meghan-kradolfer in https://github.com/buildkite/agent/pull/4168

## New Contributors
* @claude[bot] made their first contribution in https://github.com/buildkite/agent/pull/4140
* @meghan-kradolfer made their first contribution in https://github.com/buildkite/agent/pull/4168

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.135.0...v3.136.0
</details>



## [v6.70.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.70.0) (2026-07-24)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.69.2...v6.70.0)

### Changed
- Add Ubuntu 24.04 as a selectable Linux base OS [#1842](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1842) (@petetomasik)

### Internal
- Update changelog with v6.69.2 [#1844](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1844) (@scadu)


## [v6.69.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.69.2) (2026-07-23)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.69.1...v6.69.2)

### Changed
- Update buildkite-agent to v3.134.0 [#1843](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1843) (@renovate[bot])

### Internal
- Update changelog with v6.69.1 [#1841](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1841) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.134.0)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 790b839fe2406269dceffb0dc6d2501674db67be -->

## What's Changed
### ✨ Added
* Add `checkout-override-mode` option by @petetomasik in https://github.com/buildkite/agent/pull/4010
### 🐛 Fixed
* Fix unknown Kubernetes container exit statuses by @jamiemonserrate in https://github.com/buildkite/agent/pull/4115
### 🔧 Changed
* Nice the command subprocess so k8s boostrap can't be starved of CPU by @omehegan in https://github.com/buildkite/agent/pull/4100
### 🏠 Internal
* Add no-checkout-override flag by @scadu in https://github.com/buildkite/agent/pull/3859
* Add skip checkout tests for `no-checkout-override` by @petetomasik in https://github.com/buildkite/agent/pull/3906
* Dedupe needles in replacer using map by @DrJosh9000 in https://github.com/buildkite/agent/pull/4113
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4103
* build(deps): bump github.com/prometheus/client_golang from 1.23.2 to 1.24.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4106
* build(deps): bump cloud.google.com/go/kms from 1.31.0 to 1.32.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4108
* build(deps): bump the container-images group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4104
* build(deps): bump github.com/klauspost/compress from 1.19.0 to 1.19.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4107
* build(deps): bump the cloud-providers group across 1 directory with 11 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4114
* [A-1511] Extract updateGitSubmodules into its own method by @isaacsu in https://github.com/buildkite/agent/pull/4111


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.133.1...v3.134.0
</details>



## [v6.69.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.69.1) (2026-07-21)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.69.0...v6.69.1)

### Changed
- Update buildkite-agent to v3.133.1 [#1840](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1840) (@renovate[bot])

### Internal
- Update changelog with v6.69.0 [#1839](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1839) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.133.1)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 9501741059a738ed36696ef62454e3a240d3b3ef -->

## What's Changed
### 🐛 Fixed
* fix(api): classify http2 client connection lost as retriable by @zhming0 in https://github.com/buildkite/agent/pull/4110
### 🔧 Changed
* [A-1511] Redact repo URL credentials in repo-checkout OTel span by @isaacsu in https://github.com/buildkite/agent/pull/4099
### 🏠 Internal
* A-1542: Rename cache_key fallbackLimit to fallback_limit by @zhming0 in https://github.com/buildkite/agent/pull/4096
* [A-1511] Split internal/job/checkout.go into multiple files by @isaacsu in https://github.com/buildkite/agent/pull/4109


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.133.0...v3.133.1
</details>



## [v6.69.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.69.0) (2026-07-20)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.68.1...v6.69.0)

### Added
- CIS hardened build [#1836](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1836) (@omehegan)

- Add oldstable as a BuildkiteAgentRelease option [#1837](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1837) (@DrJosh9000)

### Changed
- Update buildkite-agent to v3.133.0 [#1838](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1838) (@renovate[bot])
- Update buildkite-agent to v3.132.0 [#1831](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1831) (@renovate[bot])

### Fixed
- Fix CIS umask compatibility: chown cfn-env and env files [#1832](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1832) (@omehegan)


### Internal
- Add changelog entry for v6.68.1 [#1829](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1829) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.133.0)</h3></summary>

## What's Changed
### 🔒 Security
* [A-1469] Re-exec agent start to hide the registration token from proc inspection by @moskyb in https://github.com/buildkite/agent/pull/4046
* Redact Go-escaped needles by @DrJosh9000 in https://github.com/buildkite/agent/pull/4091

### ✨ Added
* Set Partial Clone flags on sparse-checkout by @lizrabuya in https://github.com/buildkite/agent/pull/4044
### 🐛 Fixed
* [A-1515] Improve job log URL and deduplicate url computation by @isaacsu in https://github.com/buildkite/agent/pull/4083
### 🏠 Internal
* fix: check for `--ensure_minimum` when refreshExpiry by @ss1909 in https://github.com/buildkite/agent/pull/4085
* fix: remove archiveInfo.ArchivePath after upload by @ss1909 in https://github.com/buildkite/agent/pull/4086
* fix: Map expired artifact to ErrBlobNotFound by @ss1909 in https://github.com/buildkite/agent/pull/4087
* Suggestions for #4044 by @isaacsu in https://github.com/buildkite/agent/pull/4067
* Bump gh cli in release script to 2.96.0 by @DrJosh9000 in https://github.com/buildkite/agent/pull/4077
* Improve log URL to point to specific job by @mitchhentgesspotify in https://github.com/buildkite/agent/pull/4076
* build(deps): dependency bumps by @dependabot[bot] in #4078, #4079, #4080, #4081, #4082
* Constant-time token comparison by @DrJosh9000 in https://github.com/buildkite/agent/pull/4084
* Add TestSecretsIntegration_ConfigVarSecretNotLoggedByEnvChange by @DrJosh9000 in https://github.com/buildkite/agent/pull/4092
* Reduce Windows flakes in TestSetMetaDataBatch? by @DrJosh9000 in https://github.com/buildkite/agent/pull/4093

## New Contributors
* @mitchhentgesspotify made their first contribution in https://github.com/buildkite/agent/pull/4076

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.132.0...v3.133.0
</details>
<details>
  <summary><h3>Agent Changelog (v3.132.0)</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at e1b2453685eda0e266338a4a5dda2f51afc7081a -->

## What's Changed
### ✨ Added
* Add BUILDKITE_GCS_PATH_SUFFIX to append a suffix to GCS artifact URLs by @tomowatt in https://github.com/buildkite/agent/pull/4039
### 🏠 Internal
* A-1474: Remove --organization, --pipeline, --branch flags from cache subcommand by @zhming0 in https://github.com/buildkite/agent/pull/4051
* build(deps): bump the cloud-providers group across 1 directory with 11 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4059
* build(deps): bump the container-images group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4058
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4057
* build(deps): bump github.com/lestrrat-go/jwx/v2 from 2.1.6 to 2.1.7 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4055
* build(deps): bump github.com/go-chi/chi/v5 from 5.3.0 to 5.3.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4054
* build(deps): bump github.com/klauspost/compress from 1.18.6 to 1.19.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4053
* build(deps): bump the container-images group across 3 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4062
* build(deps): bump github.com/DataDog/datadog-go/v5 from 5.8.3 to 5.9.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/4033
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4063
* A-1437: TTL refresh on hosted cache object by @zhming0 in https://github.com/buildkite/agent/pull/4073
* feat: implement cache busting mechanism (part 2/2) by @ss1909 in https://github.com/buildkite/agent/pull/4061


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.131.0...v3.132.0
</details>



## [v6.68.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.68.1) (2026-07-07)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.68.0...v6.68.1)

### Changed
- Update buildkite-agent to v3.131.0 [#1828](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1828) (@renovate[bot])
- Add release notes for upcoming v6.68.0 [#1825](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1825) (@scadu)

### Internal
- generate-changelog: fix changelog for multi version bump [#1826](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1826) (@scadu)

<details>
  <summary><h3>Agent Changelog (v3.131.0)</h3></summary>

## What's Changed
### 🐛 Fixed
* PS-2124: GCS artifact upload to bucket root no longer uses a leading-slash key by @tomowatt in https://github.com/buildkite/agent/pull/4032
* Gate GIT_LFS_SKIP_SMUDGE on git-lfs-enabled flag by @petetomasik in https://github.com/buildkite/agent/pull/4042
* fix: let k8s command containers override BUILDKITE_SHELL/HOOKS_SHELL via podSpec env, falling back to the agent's value when unset by @ss1909 in https://github.com/buildkite/agent/pull/4047
### 🔧 Changed
* [SUP-6632]: Clarify `--include-retried-jobs` flag help text by @stephanieatte in https://github.com/buildkite/agent/pull/4049
### 🏠 Internal
* fix(cache-restore): retry s3 Download on 412 by @buildkate in https://github.com/buildkite/agent/pull/4045
* Suggestion for #4050 by @isaacsu in https://github.com/buildkite/agent/pull/4052
* Conditionally refresh cache TTL on restore (A-1454) by @zhming0 in https://github.com/buildkite/agent/pull/4050

## New Contributors
* @stephanieatte made their first contribution in https://github.com/buildkite/agent/pull/4049

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.130.0...v3.131.0
</details>



## [v6.68.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.68.0) (2026-07-01)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.67.0...v6.68.0)

### Changed
- Update buildkite-agent to v3.129.0 [#1820](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1820) (@renovate[bot])
- Update buildkite-agent to v3.130.0 [#1824](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1824) (@renovate[bot])
- Update session-manager-plugin to v1.2.835.0 [#1823](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1823) (@renovate[bot])
- Update aws-cli to v2.35.13 [#1822](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1822) (@renovate[bot])
- Build goss from source [#1821](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1821) (@scadu)
- Enhance termination script with improved metadata fetching [#1814](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1814) (@nsuma8989)
- Update changelogs for upcoming v6.67.0 [#1818](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1818) (@lizrabuya)

<details>
  <summary><h3>Agent Changelog</h3></summary>

## What's Changed
### ✨ Added
* Agent identity now available in lifecycle hooks. The agent-startup and agent-shutdown hooks now receive BUILDKITE_AGENT_IDS and BUILDKITE_AGENT_NAMES — comma-separated lists of the IDs and names of all agents registered by the process, in spawn order. Autoscalers and other hook consumers can discover registered agents from the hook environment instead of querying the API - by @catkins in https://github.com/buildkite/agent/pull/4023
* feat: add support for GIT LFS checkout by @lizrabuya in https://github.com/buildkite/agent/pull/3909
* Debounce `buildkite-agent job promise-failure` via the Job API by @jordandcarter in https://github.com/buildkite/agent/pull/3996

### 🐛 Fixed
* Avoid overriding BUILDKITE_GIT_SPARSE_CHECKOUT_PATHS when agent has no sparse config by @lizrabuya in https://github.com/buildkite/agent/pull/4029
### 🔧 Changed
* feat: Add `--reject-parse-warnings` flag to fail pipeline upload on p… by @ss1909 in https://github.com/buildkite/agent/pull/4031
### 🏠 Internal
* Stacked review changes for #3996 by @moskyb in https://github.com/buildkite/agent/pull/4027
* A-1414: support hosted cache by @zhming0 in https://github.com/buildkite/agent/pull/4028
* A-1453: tune cache restore s3 backend concurrency and part size by @zhming0 in https://github.com/buildkite/agent/pull/4037


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.129.0...v3.130.0
</details>
<details>
  <summary><h3>Agent Changelog (v3.128.0 → v3.129.0)</h3></summary>

## What's Changed
### ✨ Added
* Concurrently register spawn by @DrJosh9000 in https://github.com/buildkite/agent/pull/4014
* redactor add: Add optional filtering like env vars by @DrJosh9000 in https://github.com/buildkite/agent/pull/3605
* Add `meta-data set-batch` command by @pda in https://github.com/buildkite/agent/pull/3791
### 🔧 Changed
* Skip tracking unchanged slices in ReadFromEnvironment (suppress BUILDKITE_GIT_SUBMODULE_CLONE_CONFIG log noise) by @lizrabuya in https://github.com/buildkite/agent/pull/4015
### 🏠 Internal
* perf: speed up job integration tests by @lox in https://github.com/buildkite/agent/pull/3842
* chore: put cache logs in collapsed group by @buildkate in https://github.com/buildkite/agent/pull/4017
* chore: resolve default cache configuration file by @buildkate in https://github.com/buildkite/agent/pull/4018
* fix(cache): set flag as name singular by @buildkate in https://github.com/buildkite/agent/pull/4024


**Full Changelog**: https://github.com/buildkite/agent/compare/v3.128.0...v3.129.0
</details>


## [v6.67.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.66.2...v6.67.0) (2026-06-19)

* Add scaler event schedule jitter parameter [#1817](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1817) ([vivster7](https://github.com/vivster7))
* Bump buildkite-agent-scaler to v1.12.0 as part of [#1817](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1817) ([vivster7](https://github.com/vivster7))
* Rework log collector to use AWS CLI directly [#1815](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1815) ([JoeColeman95](https://github.com/JoeColeman95))
* Update buildkite-agent to v3.128.0 [#1816](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1816) ([renovate[bot]](https://github.com/apps/renovate))
* Update golang Docker tag to v1.26 [#1810](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1810) ([renovate[bot]](https://github.com/apps/renovate))
* Update ruby Docker tag to v4 [#1811](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1811) ([renovate[bot]](https://github.com/apps/renovate))
* Update aws-cli to v2.35.4 [#1806](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1806) ([renovate[bot]](https://github.com/apps/renovate))
* Add NestedVirtualizationEnabled launch-template parameter [#1769](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1769) ([iangmaia](https://github.com/iangmaia))
* Update buildkite/lifecycled to v3.6.0 [#1809](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1809) ([renovate[bot]](https://github.com/apps/renovate))
* Add m9g(d) instance family [#1808](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1808) ([scadu](https://github.com/scadu))
* Update buildkite plugin aws-assume-role-with-web-identity to v1.6.0 [#1807](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1807) ([renovate[bot]](https://github.com/apps/renovate))
* Update module golang.org/x/sys to v0.46.0 [#1805](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1805) ([renovate[bot]](https://github.com/apps/renovate))
* Update module golang.org/x/sync to v0.21.0 [#1804](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1804) ([renovate[bot]](https://github.com/apps/renovate))
* Update go toolchain directive to v1.26.4 [#1803](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1803) ([renovate[bot]](https://github.com/apps/renovate))
* Update docker/compose to v5.1.4 [#1799](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1799) ([renovate[bot]](https://github.com/apps/renovate))
* Update git-for-windows/git to v2.54.0 [#1802](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1802) ([renovate[bot]](https://github.com/apps/renovate))
* Update docker/buildx to v0.34.1 [#1798](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1798) ([renovate[bot]](https://github.com/apps/renovate))
* Update git-lfs/git-lfs to v3.7.1 [#1800](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1800) ([renovate[bot]](https://github.com/apps/renovate))
* Track Git for Windows version with Renovate [#1801](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1801) ([petetomasik](https://github.com/petetomasik))
* Fix git-lfs update with Renovate [#1797](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1797) ([scadu](https://github.com/scadu))
* Add release notes for v6.66.2 [#1795](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1795) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 69b020ec257eb42903116d9f4021e32986e7c245 -->

## What's Changed
### ✨ Added
* Add SSH config and env var by @mcncl in https://github.com/buildkite/agent/pull/3938
* Add support for git commit verification by @omehegan in https://github.com/buildkite/agent/pull/3905
* feat: add sparse checkout support by @mcncl in https://github.com/buildkite/agent/pull/3903
* feat: migrate agent cache CLI to cache v2 protocol by @ss1909 in https://github.com/buildkite/agent/pull/3993
* Add `buildkite-agent job promise-failure` command by @123sarahj123 in https://github.com/buildkite/agent/pull/3992
* feature: Add Job API + CLI support for setting the working directory from polyglot hooks by @francoiscampbell in https://github.com/buildkite/agent/pull/3968
### 🐛 Fixed
* Fix env set/unset panic on Job API errors by @petetomasik in https://github.com/buildkite/agent/pull/3987
* Workaround for ETXTBSY flake by @DrJosh9000 in https://github.com/buildkite/agent/pull/3999
* Clarify redaction failures without Job API by @jamiemonserrate in https://github.com/buildkite/agent/pull/3997
* Fix delayed disconnect-after-job in streaming ping mode by @maleadt in https://github.com/buildkite/agent/pull/3994
### 🔧 Changed
* chore: Add artifact upload timing summary by @lox in https://github.com/buildkite/agent/pull/3981
* chore: Add artifact upload span attributes by @lox in https://github.com/buildkite/agent/pull/3982
* feat: Change ID to Name in the agent to match v2 (follow up on #3993) by @ss1909 in https://github.com/buildkite/agent/pull/3998
* feat: Support fallbackLimit for agent keyPart by @ss1909 in https://github.com/buildkite/agent/pull/4007
* feat: Add branch, step, and pipeline as agent cache-key facts, resolv… by @ss1909 in https://github.com/buildkite/agent/pull/4008
### 🏠 Internal
* build(deps): bump the golang-x group with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3983
* build(deps): bump the cloud-providers group across 1 directory with 11 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3972
* build(deps): bump the container-images group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3928
* build(deps): bump the container-images group across 5 directories with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3984
* build(deps): bump the container-images group across 3 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/3985
* build(deps): bump the cloud-providers group across 1 directory with 10 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3986
* chore: run go1.26.3 fix ./... by @DrJosh9000 in https://github.com/buildkite/agent/pull/3970
* build(deps): bump github.com/buildkite/go-buildkite/v4 from 4.22.0 to 4.23.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/3973
* [TE-6071] Request xgboost selection plan in collect-commit-metadata by @gchan in https://github.com/buildkite/agent/pull/3988
* lint: Prefer t.Context in tests by @lox in https://github.com/buildkite/agent/pull/3977
* fix: Test build failure due to missing context import by @DrJosh9000 in https://github.com/buildkite/agent/pull/3989
* fix: flaky TestCollect_Literal by @DrJosh9000 in https://github.com/buildkite/agent/pull/3990
* fix: flaky TestContextCancelInterrupts by @DrJosh9000 in https://github.com/buildkite/agent/pull/3991
* pin creack/pty version in go mod by @jeremybumsted in https://github.com/buildkite/agent/pull/3995
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4001
* build(deps): bump the golang-x group across 1 directory with 3 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4000
* build(deps): bump the container-images group across 3 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/4004
* build(deps): bump the container-images group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4005
* build(deps): bump the cloud-providers group across 1 directory with 8 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/4006
* build(deps): bump the otel group across 1 directory with 9 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3971
* A-1376 part 1: e2e test for basic cache read/write by @zhming0 in https://github.com/buildkite/agent/pull/4009
* A-1376 part 3: e2e test for filesystem integrity by @zhming0 in https://github.com/buildkite/agent/pull/4011
* A-1376 part 4: e2e test cache fallback logic by @zhming0 in https://github.com/buildkite/agent/pull/4012

## New Contributors
* @jeremybumsted made their first contribution in https://github.com/buildkite/agent/pull/3995
* @jamiemonserrate made their first contribution in https://github.com/buildkite/agent/pull/3997
* @maleadt made their first contribution in https://github.com/buildkite/agent/pull/3994

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.127.2...v3.128.0
</details>

## [v6.66.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.66.2) (2026-06-05)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.66.1...v6.66.2)

### Changed
- Update buildkite-agent to v3.127.2 [#1794](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1794) (@renovate[bot])
- Bump golang.org/x/sys from 0.44.0 to 0.45.0 [#1788](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1788) (@dependabot[bot])
- Update session-manager-plugin to v1.2.814.0 [#1793](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1793) (@renovate[bot])
- Update aws-cli to v2.34.58 [#1792](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1792) (@renovate[bot])
- Improve fix-perms with parallelism and progress output [#1791](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1791) (@JoeColeman95)

### Internal
- Add changelog for upcoming v6.66.1 release [#1790](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1790) (@scadu)

<details>
  <summary><h3>Agent Changelog</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at b656ddd75f74adaf1c196f9f9b92e864f3a05cb7 -->

## What's Changed
### ✨ Added
* PF-9591-traceset added  end-to-end W3C tracestate propagation to the agent by @SorchaAbel in https://github.com/buildkite/agent/pull/3958
* feat: Configure artifact upload concurrency by @lox in https://github.com/buildkite/agent/pull/3976
### 🐛 Fixed
* Retry git checkout when per-attempt timeout fires by @scadu in https://github.com/buildkite/agent/pull/3962
### 🏠 Internal
* fix: missing \ in release-homebrew.sh by @DrJosh9000 in https://github.com/buildkite/agent/pull/3955
* A-1270 part 1: move zstash into agent repo by @zhming0 in https://github.com/buildkite/agent/pull/3953
* A-1270 part 2: merge zstash with cache package by @zhming0 in https://github.com/buildkite/agent/pull/3956
* A-1270 part 3: refactor cache package tighten seperation of concern by @zhming0 in https://github.com/buildkite/agent/pull/3959
* internal: Add comments about env files by @DrJosh9000 in https://github.com/buildkite/agent/pull/3957
* A-1270 part 4: consolidate cache and agent API layer by @zhming0 in https://github.com/buildkite/agent/pull/3960
* A-1270 part 5: rename Cache -> Cache Entry by @zhming0 in https://github.com/buildkite/agent/pull/3961
* Release oldstable from v3, edge from v4 by @DrJosh9000 in https://github.com/buildkite/agent/pull/3931
* A-1320 retry cache commands by @buildkate in https://github.com/buildkite/agent/pull/3963
* Enable release pipeline for v... branches by @DrJosh9000 in https://github.com/buildkite/agent/pull/3964
* refactor(cache): rename Save/Restore to RunSave/RunRestore by @buildkate in https://github.com/buildkite/agent/pull/3965
* Replaces docs redirects for v2/v3 by @karensawrey in https://github.com/buildkite/agent/pull/3969

## New Contributors
* @quinn-diesel made their first contribution in https://github.com/buildkite/agent/pull/3980

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.127.1...v3.127.2
</details>


## [v6.66.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.66.1) (2026-05-26)
[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.66.0...v6.66.1)

### Changed
- Update buildkite-agent to v3.127.1 [#1789](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1789) (@renovate[bot])

### Internal
- Fix changelog formatting [#1787](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1787) (@scadu)
- Update CHANGELOG for version v6.66.0 [#1786](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1786) (@JoeColeman95)

<details>
  <summary><h3>Agent Changelog</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at afebd3773003d6b3f9ad2d0f66e2b51e0d867bc9 -->

## What's Changed
### 🔒 Security
* fix: remove eval from install.sh by @DrJosh9000 in https://github.com/buildkite/agent/pull/3940
### 🐛 Fixed
* fix: resume after job dispatch drops job by @DrJosh9000 in https://github.com/buildkite/agent/pull/3930
* fix: Stop sending file paths on context cancellation by @DrJosh9000 in https://github.com/buildkite/agent/pull/3933
* fix: nil deref if HTTP/2 is disabled by @DrJosh9000 in https://github.com/buildkite/agent/pull/3935
* Fix error variable shadowing causing incorrect OTEL spans in hooks by @calebfroese in https://github.com/buildkite/agent/pull/3932
* fix: Always restore process umask by @DrJosh9000 in https://github.com/buildkite/agent/pull/3939
* fix: k8s bootstrap: swap env var precedence, with specific overrides by @DrJosh9000 in https://github.com/buildkite/agent/pull/3944
### 🏠 Internal
* A-1214 part 4: allow a special release label by @zhming0 in https://github.com/buildkite/agent/pull/3921
* internal: [TE-5828] Add bktec plan step to collect commit metadata on agent builds by @gchan in https://github.com/buildkite/agent/pull/3924
* internal: Bump test-engine-client to v2.5.1 and unify bktec call sites by @gchan in https://github.com/buildkite/agent/pull/3925
* Update versioned brew formula based on version being released by @DrJosh9000 in https://github.com/buildkite/agent/pull/3934
* fix: record temporary homeDir for later cleanup by @DrJosh9000 in https://github.com/buildkite/agent/pull/3942
* chore: Add comments rationalising authless world-accessible socket by @DrJosh9000 in https://github.com/buildkite/agent/pull/3943
* build(deps): bump the cloud-providers group across 1 directory with 8 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3950
* build(deps): bump github.com/go-chi/chi/v5 from 5.2.5 to 5.3.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/3946
* build(deps): bump github.com/buildkite/go-pipeline from 0.17.0 to 0.17.1 by @dependabot[bot] in https://github.com/buildkite/agent/pull/3947
* build(deps): bump the golang-x group across 1 directory with 3 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3945
* build(deps): bump connectrpc.com/connect from 1.19.2 to 1.20.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/3948
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/3949
* build(deps): bump github.com/buildkite/go-buildkite/v4 from 4.21.0 to 4.22.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/3915
* build(deps): bump the container-images group across 2 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/3951
* build(deps): bump the container-images group across 2 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/3952

## New Contributors
* @gchan made their first contribution in https://github.com/buildkite/agent/pull/3924
* @calebfroese made their first contribution in https://github.com/buildkite/agent/pull/3932

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.127.0...v3.127.1
</details>


## [v6.66.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.65.0...v6.66.0) (2026-05-13)

* Update buildkite-agent to v3.127.0 [#1784](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1784) ([renovate[bot]](https://github.com/apps/renovate))
* Bump golang.org/x/sys from 0.43.0 to 0.44.0 [#1783](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1783) ([dependabot[bot]](https://github.com/apps/dependabot))
* Add changelog for v6.65.0 [#1781](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1781) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

<!-- Release notes generated using configuration in .github/release.yml at 8d101a1d26400fa887eef50d38b3f817d0bafc55 -->

## What's Changed
### ✨ Added
* feat: add BUILDKITE_JOB_TIMED_OUT env var for hooks by @mastermanas805 in https://github.com/buildkite/agent/pull/3871
* Add BUILDKITE_GIT_CHECKOUT_TIMEOUT timeout to add upper duration on the checkout hook by @brandonnovick in https://github.com/buildkite/agent/pull/3794
### 🐛 Fixed
* fix: surface permission errors when checking plugin directories by @ss1909 in https://github.com/buildkite/agent/pull/3907
### 🏠 Internal
* A-1244 agent: fix issue template and add an affiliation field by @zhming0 in https://github.com/buildkite/agent/pull/3918
* A-1214 part 1: implement a PR label linter by @zhming0 in https://github.com/buildkite/agent/pull/3893
* A-1214 part 2: revamp agent release process by @zhming0 in https://github.com/buildkite/agent/pull/3917
* A-1214 part 3: update agent release skill and remove bin/release by @zhming0 in https://github.com/buildkite/agent/pull/3919
* build(deps): bump cloud.google.com/go/kms from 1.30.0 to 1.31.0 by @dependabot[bot] in https://github.com/buildkite/agent/pull/3916
* build(deps): bump the cloud-providers group with 4 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3914
* build(deps): bump the container-images group across 1 directory with 3 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3913
* build(deps): bump the container-images group across 4 directories with 1 update by @dependabot[bot] in https://github.com/buildkite/agent/pull/3911
* build(deps): bump the golang-x group with 4 updates by @dependabot[bot] in https://github.com/buildkite/agent/pull/3910
* A-1214 part 5: upgrade gh version on release pipeline by @zhming0 in https://github.com/buildkite/agent/pull/3922

## New Contributors
* @brandonnovick made their first contribution in https://github.com/buildkite/agent/pull/3794

**Full Changelog**: https://github.com/buildkite/agent/compare/v3.126.0...v3.127.0
</details>


## [v6.65.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.64.0...v6.65.0) (2026-05-08)

### Changed
* Update buildkite-agent to v3.126.0 [#1778](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1778) ([renovate[bot]](https://github.com/apps/renovate))

### Dependency updates
* Update go toolchain directive to v1.26.3 [#1779](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1779) ([renovate[bot]](https://github.com/apps/renovate))

### Internal
* Add changelog for v6.63.0 [#1772](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1772) ([scadu](https://github.com/scadu))
* Add release notes for v6.64.0 [#1777](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1777) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.126.0](https://github.com/buildkite/agent/tree/v3.126.0) (2026-05-07)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.125.0...v3.126.0)

### Added
- Add `priority` and `queue` labels to the Prometheus job-start/end counters, plus a new `jobsRunning` gauge with the same labels [#3900](https://github.com/buildkite/agent/pull/3900) (@buildkate)

### Changed
- Document `BUILDKITE_S3_PROFILE` in `buildkite-agent artifact upload --help` [#3869](https://github.com/buildkite/agent/pull/3869) (@mastermanas805)

### Internal
- Remove `omitempty` JSON tags from `api.Job` (the struct is only ever unmarshalled from API responses, so the tags had no effect) [#3902](https://github.com/buildkite/agent/pull/3902) (@buildkate)
- Dependabot updates: [#3847](https://github.com/buildkite/agent/pull/3847), [#3860](https://github.com/buildkite/agent/pull/3860), [#3879](https://github.com/buildkite/agent/pull/3879), [#3885](https://github.com/buildkite/agent/pull/3885), [#3886](https://github.com/buildkite/agent/pull/3886), [#3888](https://github.com/buildkite/agent/pull/3888), [#3890](https://github.com/buildkite/agent/pull/3890), [#3891](https://github.com/buildkite/agent/pull/3891), [#3895](https://github.com/buildkite/agent/pull/3895) (@dependabot[bot])
</details>


## [v6.64.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.63.0...v6.64.0) (2026-05-04)

### Changed
* Update buildkite-agent to v3.125.0 [#1776](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1776) ([renovate[bot]](https://github.com/apps/renovate))
* Update aws-cli to v2.34.41 [#1774](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1774) ([renovate[bot]](https://github.com/apps/renovate))
* Update go toolchain directive to v1.26.2 [#1775](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1775) ([renovate[bot]](https://github.com/apps/renovate))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.125.0](https://github.com/buildkite/agent/tree/v3.125.0) (2026-05-04)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.124.0...v3.125.0)

### Added
- Multipart S3 download for faster artifact downloads [#3875](https://github.com/buildkite/agent/pull/3875) (@buildkate)
- New `--fail-on-missing-tags` flag (and `BUILDKITE_AGENT_FAIL_ON_MISSING_TAGS` env var) to exit the agent on startup if a configured cloud tag source (EC2/ECS/GCP) returns no tags [#3801](https://github.com/buildkite/agent/pull/3801) (@omehegan)
- Automatic tracing for CLI subcommands (e.g. `artifact upload`, `pipeline upload`) when `BUILDKITE_TRACING_BACKEND=opentelemetry` and a `TRACEPARENT` is present [#3866](https://github.com/buildkite/agent/pull/3866) (@ss1909)
- Register `application/zstd` MIME type for `.zst` artifact uploads [#3864](https://github.com/buildkite/agent/pull/3864) (@ladd)

### Fixed
- Preserve literal percent sequences in JSON job logs (previously rewritten by Go format-string handling) [#3877](https://github.com/buildkite/agent/pull/3877) (@friel-openai)

### Internal
- Remove Bazel from the agent build [#3873](https://github.com/buildkite/agent/pull/3873) (@moskyb)
- Rename `logger.Logger` methods to end in `f` (e.g. `Debugf`, `Infof`) [#3878](https://github.com/buildkite/agent/pull/3878) [#3881](https://github.com/buildkite/agent/pull/3881) (@DrJosh9000, @buildkate)
- Separate OTel provider provisioning from span generation [#3880](https://github.com/buildkite/agent/pull/3880) (@ss1909)
- Only log the first stream connection to reduce log noise [#3872](https://github.com/buildkite/agent/pull/3872) (@moskyb)
- Remove and prevent use of assert libraries (testify) [#3858](https://github.com/buildkite/agent/pull/3858) (@DrJosh9000)
- Bump go-pipeline to v0.17.0 [#3865](https://github.com/buildkite/agent/pull/3865) (@CerealBoy)
</details>

## [v6.63.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.62.1...v6.63.0) (2026-04-28)

### Changed
* Update buildkite-agent to v3.124.0 [#1771](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1771) ([renovate[bot]](https://github.com/apps/renovate))

### Internal
* Add changelog for v6.62.1 [#1768](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1768) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.124.0](https://github.com/buildkite/agent/tree/v3.124.0) (2026-04-28)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.123.1...v3.124.0)

### Added
- feat: build and publish freebsd/arm64 binary [#3855](https://github.com/buildkite/agent/pull/3855) (@buildkate)
- feat: add metrics to record histogram of chunk sizes and compressed size [#3833](https://github.com/buildkite/agent/pull/3833) (@wolfeidau)

### Changed
- fix: Hide detached-HEAD advice [#3851](https://github.com/buildkite/agent/pull/3851) (@DrJosh9000)
- Big process refactor, improved Windows signal handling [#3814](https://github.com/buildkite/agent/pull/3814) (@DrJosh9000)

### Fixed
- fix: use single-quoted shell escaping for --format env output [#3856](https://github.com/buildkite/agent/pull/3856) (@ss1909)
- fix: More consistent protected env vars [#3838](https://github.com/buildkite/agent/pull/3838) (@DrJosh9000)
- fix: set PTY raw mode before process start [#3837](https://github.com/buildkite/agent/pull/3837) (@lox)

### Internal
- fix: Flakes in shell_test.go due to missing signal grace period [#3854](https://github.com/buildkite/agent/pull/3854) (@DrJosh9000)
- fix: Make TestChunksIntervalSeconds less flaky [#3850](https://github.com/buildkite/agent/pull/3850) (@DrJosh9000)
- chore: rename mise config and add tasks [#3839](https://github.com/buildkite/agent/pull/3839) (@lox)
- feat: migrate to github.com/klauspost/compress/gzip for optimized deflate [#3832](https://github.com/buildkite/agent/pull/3832) (@wolfeidau)
- Removal manual gates from deployment process [#3830](https://github.com/buildkite/agent/pull/3830) (@zhming0)
- Normalise HTTP status-based retry policies across the agent [#3827](https://github.com/buildkite/agent/pull/3827) (@moskyb)
</details>

## [v6.62.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.62.0...v6.62.1) (2026-04-17)

### Changed
* Update buildkite-agent to v3.123.1 [#1767](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1767) ([renovate[bot]](https://github.com/apps/renovate))

### Dependency updates
* Bump golang.org/x/sys from 0.42.0 to 0.43.0 [#1764](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1764) ([dependabot[bot]](https://github.com/apps/dependabot))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.123.1](https://github.com/buildkite/agent/tree/v3.123.1) (2026-04-17)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.123.0...v3.123.1)

### Fixed
- Fix `--glob-resolve-follow-symlinks` regression [#3828](https://github.com/buildkite/agent/pull/3828) (@zhming0)
- Prevent snapshot logic if command phase isn't included [#3825](https://github.com/buildkite/agent/pull/3825) (@DrJosh9000)
- Per-agent snapshot clones for git mirrors [#3789](https://github.com/buildkite/agent/pull/3789) (@DrJosh9000)

### Internal
- E2E test coverage for bulk artifacts upload/download [#3824](https://github.com/buildkite/agent/pull/3824) (@zhming0)
- Dependabot updates: [#3816](https://github.com/buildkite/agent/pull/3816), [#3817](https://github.com/buildkite/agent/pull/3817), [#3818](https://github.com/buildkite/agent/pull/3818), [#3819](https://github.com/buildkite/agent/pull/3819) (@dependabot[bot])
</details>


## [v6.62.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.61.0...v6.62.0) (2026-04-14)

### Changed
* Update buildkite-agent to v3.123.0 [#1765](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1765) ([renovate[bot]](https://github.com/apps/renovate))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.123.0](https://github.com/buildkite/agent/tree/v3.123.0) (2026-04-14)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.122.0...v3.123.0)

### Added
- Add zip archive support for plugins [#3713](https://github.com/buildkite/agent/pull/3713) (@adnowakodbx1)
- Support PowerShell 7 [#3759](https://github.com/buildkite/agent/pull/3759) (@markmssd)
- Allow K8s container start timeout to be configured [#3820](https://github.com/buildkite/agent/pull/3820) (@zhming0)
- Make checkout retry attempt configurable, increasing default retry [#3822](https://github.com/buildkite/agent/pull/3822) (@zhming0)

### Fixed
- Fix incorrect check in TestAnnotateMaxBodySize, clean up assert [#3810](https://github.com/buildkite/agent/pull/3810) (@DrJosh9000)
- Compile badChars regexp once [#3811](https://github.com/buildkite/agent/pull/3811) (@DrJosh9000)
- Refactor ArtifactBatchCreator to use iterator [#3812](https://github.com/buildkite/agent/pull/3812) (@zhming0)

### Internal
- Release script [#3806](https://github.com/buildkite/agent/pull/3806) (@swebb)
- Dependabot updates: [#3813](https://github.com/buildkite/agent/pull/3813) (@dependabot[bot])
</details>


## [v6.61.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.60.0...v6.61.0) (2026-04-09)

### Changed
* Set agent-edge as default agent endpoint [#1761](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1761) ([scadu](https://github.com/scadu))
* Update buildkite-agent to v3.122.0 [#1760](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1760) ([renovate[bot]](https://github.com/apps/renovate))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.122.0](https://github.com/buildkite/agent/tree/v3.122.0) (2026-04-09)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.121.1...v3.122.0)

> [!TIP] 
> 🎉 ✨  **[Streaming job dispatch](https://buildkite.com/docs/agent/self-hosted/configure/job-dispatch#streaming-job-dispatch) (General Availability):** Starting this version, Agent's default endpoint has been changed to `https://agent-edge.buildkite.com/v3`, we expect this to vastly accelerate job acceptance latency. 

### Changed
- Streaming Job Dispatch is now enabled by default: the default agent API endpoint has been changed from `https://agent.buildkite.com/v3` to `https://agent-edge.buildkite.com/v3` [#3808](https://github.com/buildkite/agent/pull/3808) (@zhming0)
</details>


## [v6.60.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.59.0...v6.60.0) (2026-04-08)

### Changed
* Update buildkite-agent to v3.121.1 [#1758](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1758) ([renovate[bot]](https://github.com/apps/renovate))

### Fixed
* Windows: fix UTF-16 BOM in JWKS file and icacls grants [#1756](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1756) ([royxu6](https://github.com/royxu6))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.121.1](https://github.com/buildkite/agent/tree/v3.121.1) (2026-04-08)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.121.0...v3.121.1)

### Change

- Map executor setup failures to exit_status -1 [#3769](https://github.com/buildkite/agent/pull/3769) ([kainanpeace666](https://github.com/kainanpeace666))

### Fix

- Don't send commit metadata when BUILDKITE_SKIP_CHECKOUT is set [#3790](https://github.com/buildkite/agent/pull/3790) ([swebb](https://github.com/swebb))

### Security

- Go 1.25.9 [#3805](https://github.com/buildkite/agent/pull/3805) ([swebb](https://github.com/swebb))

### Dependency updates

- build(deps): bump docker/library/golang from 1.25.8 to 1.25.9 in /.buildkite in the container-images group across 1 directory [#3804](https://github.com/buildkite/agent/pull/3804) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump cloud.google.com/go/kms from 1.26.0 to 1.27.0 [#3799](https://github.com/buildkite/agent/pull/3799) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump the cloud-providers group across 1 directory with 6 updates [#3797](https://github.com/buildkite/agent/pull/3797) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump github.com/buildkite/go-buildkite/v4 from 4.17.0 to 4.18.0 [#3798](https://github.com/buildkite/agent/pull/3798) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump the container-images group across 5 directories with 1 update [#3796](https://github.com/buildkite/agent/pull/3796) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump the otel group with 5 updates [#3795](https://github.com/buildkite/agent/pull/3795) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump github.com/buildkite/go-buildkite/v4 from 4.16.0 to 4.17.0 [#3787](https://github.com/buildkite/agent/pull/3787) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump the cloud-providers group with 8 updates [#3786](https://github.com/buildkite/agent/pull/3786) ([dependabot[bot]](https://github.com/apps/dependabot))
- build(deps): bump the container-images group across 3 directories with 1 update [#3785](https://github.com/buildkite/agent/pull/3785) ([dependabot[bot]](https://github.com/apps/dependabot))
</details>

## [v6.59.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.6...v6.59.0) (2026-04-06)

### Changed
* Fix quoting on keyfile in buildkite windows stack [#1754](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1754) ([royxu6](https://github.com/royxu6))

### Internal
* Update changelog with v6.58.6 [#1751](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1751) ([scadu](https://github.com/scadu))
* Update aws-cli to v2.34.21 [#1752](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1752) ([renovate[bot]](https://github.com/apps/renovate))
* Update session-manager-plugin to v1.2.792.0 [#1753](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1753) ([renovate[bot]](https://github.com/apps/renovate))

## [v6.58.6](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.5...v6.58.6) (2026-03-31)

### Changed
* Update buildkite-agent to v3.121.0 [#1750](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1750) ([renovate[bot]](https://github.com/apps/renovate))

### Added
* Add param to explicitly set DeleteOnTermination [#1749](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1749) ([petetomasik](https://github.com/petetomasik))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.121.0](https://github.com/buildkite/agent/tree/v3.121.0) (2026-03-25)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.120.3...v3.121.0)

> [!TIP]
> In order to make Git Mirrors more reliable, checkouts using a mirror can now be *dissociated* from the mirror. This approach still avoids fetching objects from the remote if they are present the mirror, but stores a copy of the objects in the checkout, preventing the checkout from becoming corrupted through entirely normal operation of the mirror.
> To opt into this behaviour set the flag `--git-mirror-checkout-mode=dissociate` or agent environment variable `BUILDKITE_GIT_MIRROR_CHECKOUT_MODE=dissociate`.

### Added
- Add GCP KMS Signing [#3660](https://github.com/buildkite/agent/pull/3660) (@tomowatt)
- Support for dissociated clones of git mirrors [#3775](https://github.com/buildkite/agent/pull/3775), [#3788](https://github.com/buildkite/agent/pull/3788) (@DrJosh9000)
- Add `--subject-claim` flag to `oidc request-token` [#3784](https://github.com/buildkite/agent/pull/3784) (@zero51)

### Changed
- Job logger trace correlation [#3782](https://github.com/buildkite/agent/pull/3782) (@aapzu)
</details>

## [v6.58.5](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.4...v6.58.5) (2026-03-24)

### Changed

* Disable me-south-1 region [#1747](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1747) ([scadu](https://github.com/scadu))
* Update buildkite-agent to v3.120.3 [#1745](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1745) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite-agent to v3.120.2 [#1743](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1743) ([renovate[bot]](https://github.com/apps/renovate))
* add python3.14 variants [#1742](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1742) ([mcncl](https://github.com/mcncl))

### Internal
* Update changelog with v6.58.4 release [#1740](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1740) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.120.3](https://github.com/buildkite/agent/tree/v3.120.3) (2026-03-24)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.120.2...v3.120.3)

> [!TIP] 
> 🎉 ✨  **Streaming job dispatch (Public Preview):** Version 3.120.0 adds opt-in support for a new streaming connection between agents and Buildkite, significantly reducing job acceptance latency for self-hosted agents. To try it, start your agent with `--endpoint https://agent-edge.buildkite.com/v3`, for example:
>
>     buildkite-agent start --endpoint https://agent-edge.buildkite.com/v3
>
> You may alternatively use the environment variable `BUILDKITE_AGENT_ENDPOINT` or edit your `buildkite-agent.cfg` to contain `endpoint=https://agent-edge.buildkite.com/v3`.
>
> This capability is in public preview and will become the default in a future release. If you have any feedback or run into issues, please reach out to support@buildkite.com.

### Fixed
- A-1020: make connect.CodeInternal error recoverable for pings stream [#3780](https://github.com/buildkite/agent/pull/3780) (@zhming0)

### Internal
- Update/clarify supported Windows versions [#3776](https://github.com/buildkite/agent/pull/3776) (@petetomasik)

### Dependency updates
- build(deps): bump the cloud-providers group with 2 updates [#3777](https://github.com/buildkite/agent/pull/3777) (@dependabot[bot])
- build(deps): bump the container-images group across 5 directories with 1 update [#3778](https://github.com/buildkite/agent/pull/3778) (@dependabot[bot])
- build(deps): bump the container-images group across 1 directory with 2 updates [#3779](https://github.com/buildkite/agent/pull/3779) (@dependabot[bot])
</details>


## [v6.58.5](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.4...v6.58.5) (2026-03-24)

### Changed

* Update buildkite-agent to v3.120.3 [#1745](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1745) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite-agent to v3.120.2 [#1743](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1743) ([renovate[bot]](https://github.com/apps/renovate))
* add python3.14 variants [#1742](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1742) ([mcncl](https://github.com/mcncl))

### Internal
* Update changelog with v6.58.4 release [#1740](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1740) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.120.3](https://github.com/buildkite/agent/tree/v3.120.3) (2026-03-24)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.120.2...v3.120.3)

> [!TIP] 
> 🎉 ✨  **Streaming job dispatch (Public Preview):** Version 3.120.0 adds opt-in support for a new streaming connection between agents and Buildkite, significantly reducing job acceptance latency for self-hosted agents. To try it, start your agent with `--endpoint https://agent-edge.buildkite.com/v3`, for example:
>
>     buildkite-agent start --endpoint https://agent-edge.buildkite.com/v3
>
> You may alternatively use the environment variable `BUILDKITE_AGENT_ENDPOINT` or edit your `buildkite-agent.cfg` to contain `endpoint=https://agent-edge.buildkite.com/v3`.
>
> This capability is in public preview and will become the default in a future release. If you have any feedback or run into issues, please reach out to support@buildkite.com.

### Fixed
- A-1020: make connect.CodeInternal error recoverable for pings stream [#3780](https://github.com/buildkite/agent/pull/3780) (@zhming0)

### Internal
- Update/clarify supported Windows versions [#3776](https://github.com/buildkite/agent/pull/3776) (@petetomasik)

### Dependency updates
- build(deps): bump the cloud-providers group with 2 updates [#3777](https://github.com/buildkite/agent/pull/3777) (@dependabot[bot])
- build(deps): bump the container-images group across 5 directories with 1 update [#3778](https://github.com/buildkite/agent/pull/3778) (@dependabot[bot])
- build(deps): bump the container-images group across 1 directory with 2 updates [#3779](https://github.com/buildkite/agent/pull/3779) (@dependabot[bot])
</details>


## [v6.58.4](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.3...v6.58.4) (2026-03-18)

### Changed

* Update buildkite-agent to v3.120.1 [#1739](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1739) ([renovate[bot]](https://github.com/apps/renovate))

### Internal
* Add release notes for 6.58.3 [#1738](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1738) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.120.1](https://github.com/buildkite/agent/tree/v3.120.1) (2026-03-17)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.120.0...v3.120.1)

> [!TIP] 
> 🎉 ✨  **Streaming job dispatch (Public Preview):** Version 3.120.0 adds opt-in support for a new streaming connection between agents and Buildkite, significantly reducing job acceptance latency for self-hosted agents. To try it, start your agent with `--endpoint https://agent-edge.buildkite.com/v3`, for example:
>
>     buildkite-agent start --endpoint https://agent-edge.buildkite.com/v3
>
> You may alternatively use the environment variable `BUILDKITE_AGENT_ENDPOINT` or edit your `buildkite-agent.cfg` to contain `endpoint=https://agent-edge.buildkite.com/v3`.
>
> This capability is in public preview and will become the default in a future release. If you have any feedback or run into issues, please reach out to support@buildkite.com.

### Fixed
- Adds `API_KEY` values to the redacted list [#3761](https://github.com/buildkite/agent/pull/3761) (@mcncl)
- fix: Support []string fields in ReadFromEnvironment [#3767](https://github.com/buildkite/agent/pull/3767) (@DrJosh9000)

### Internal
- Trigger docs-draft-writer pipeline on merge to main [#3760](https://github.com/buildkite/agent/pull/3760) (@omehegan)

### Dependency updates
- build(deps): bump the container-images group across 1 directory with 2 updates [#3764](https://github.com/buildkite/agent/pull/3764) (@dependabot[bot])
- build(deps): bump the container-images group across 5 directories with 2 updates [#3766](https://github.com/buildkite/agent/pull/3766) (@dependabot[bot])
- build(deps): bump the golang-x group with 3 updates [#3762](https://github.com/buildkite/agent/pull/3762) (@dependabot[bot])
- build(deps): bump the cloud-providers group with 8 updates [#3765](https://github.com/buildkite/agent/pull/3765) (@dependabot[bot])
</details>


## [v6.58.3](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.2...v6.58.3) (2026-03-16)

### Changed

* Update buildkite-agent to v3.120.0 [#1737](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1737) ([renovate[bot]](https://github.com/apps/renovate))
* Add missing Graviton instance families to UsingArmInstances condition [#1736](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1736) ([mipearson](https://github.com/mipearson))

### Internal
* Update changelog with v6.58.2 [#1735](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1735) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.120.0](https://github.com/buildkite/agent/tree/v3.120.0) (2026-03-13)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.119.2...v3.120.0)

> [!TIP] 
> 🎉 ✨  **Streaming job dispatch (Public Preview):** This release adds opt-in support for a new streaming connection between agents and Buildkite, significantly reducing job acceptance latency for self-hosted agents. To try it, start your agent with `--endpoint https://agent-edge.buildkite.com/v3`, for example:
>
>     buildkite-agent start --endpoint https://agent-edge.buildkite.com/v3
>
> You may alternatively use the environment variable `BUILDKITE_AGENT_ENDPOINT` or edit your `buildkite-agent.cfg` to contain `endpoint=https://agent-edge.buildkite.com/v3`.
>
> This capability is in public preview and will become the default in a future release. If you have any feedback or run into issues, please reach out to support@buildkite.com.

> [!NOTE]
> The minimum version of Go used to build the agent is now Go 1.25.

### Fixed
- fix: Make submodule clone config an agent config [#3752](https://github.com/buildkite/agent/pull/3752) (@DrJosh9000)
- fix: prevent header times scan panic after stop [#3740](https://github.com/buildkite/agent/pull/3740) (@lox)
- fix: handle multiple lifecycle hooks without closed pipe reuse [#3741](https://github.com/buildkite/agent/pull/3741) (@lox)
- fix: potential deadlock in baton [#3754](https://github.com/buildkite/agent/pull/3754) (@DrJosh9000)
- fix: Use targetPath helper and tempfile for Azure Blob download [#3751](https://github.com/buildkite/agent/pull/3751) (@DrJosh9000)

### Internal

- Add feature detection for streaming pings [#3757](https://github.com/buildkite/agent/pull/3757) (@moskyb)
- chore: Apply other go fixes [#3756](https://github.com/buildkite/agent/pull/3756) (@DrJosh9000)
- chore: use WaitGroup.Go where possible [#3755](https://github.com/buildkite/agent/pull/3755) (@DrJosh9000)

### Dependency updates

- build(deps): bump the container-images group across 5 directories with 1 update [#3749](https://github.com/buildkite/agent/pull/3749) (@dependabot[bot])
- Upgrade to Go 1.25 and update all dependencies [#3750](https://github.com/buildkite/agent/pull/3750) (@DrJosh9000)
</details>


## [v6.58.2](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.1...v6.58.2) (2026-03-10)

### Changed
* Update buildkite-agent to v3.119.2 [#1731](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1731) ([renovate[bot]](https://github.com/apps/renovate))
* Update Go version to 1.26.1 for fixperms binary [#1734](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1734) ([scadu](https://github.com/scadu))
* Update buildkite/buildkite-agent-scaler to v1.11.2 [#1732](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1732) ([renovate[bot]](https://github.com/apps/renovate))
* Update dependency go to v1.26.1 [#1733](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1733) ([renovate[bot]](https://github.com/apps/renovate))
* Bump golang.org/x/sys from 0.41.0 to 0.42.0 [#1730](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1730) ([dependabot[bot]](https://github.com/apps/dependabot))

### Internal
* Bump changelog for v6.58.1 [#1727](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1727) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.119.2](https://github.com/buildkite/agent/tree/v3.119.2) (2026-03-09)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.119.1...v3.119.2)

### Added

- Generate a warning when cache is specified on self-hosted jobs [#3743](https://github.com/buildkite/agent/pull/3743) (@CerealBoy)

### Internal

- chore: add mise config for go and golangci-lint [#3739](https://github.com/buildkite/agent/pull/3739) (@lox)
</details>


## [v6.58.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.58.0...v6.58.1) (2026-03-04)

### Changed
* Update buildkite-agent to v3.119.1 [#1726](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1726) ([renovate[bot]](https://github.com/apps/renovate))
* Update dependency go to v1.26.0 [#1724](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1724) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite/elastic-ci-stack-s3-secrets-hooks to v2.8.0 [#1723](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1723) ([renovate[bot]](https://github.com/apps/renovate))
* Update aws-cli to v2.34.0 [#1722](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1722) ([renovate[bot]](https://github.com/apps/renovate))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.119.1](https://github.com/buildkite/agent/tree/v3.119.1) (2026-03-04)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.119.0...v3.119.1)

### Fixed

- Validate ping mode flag, tweak log levels [#3734](https://github.com/buildkite/agent/pull/3734) (@DrJosh9000)
- Default ping-mode to ping-only for now [#3733](https://github.com/buildkite/agent/pull/3733) (@moskyb)
</details>

## [v6.58.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.57.0...v6.58.0) (2026-02-26)

### Changed
* Update buildkite-agent to v3.118.1 [#1720](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1720) ([renovate[bot]](https://github.com/apps/renovate))

### Fixed
* Fix: Add shebang to refresh_authorized_keys script [#1713](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1713) ([rl-io](https://github.com/rl-io))

### Internal
* Update changelog for v6.57.0 [#1718](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1718) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.118.1](https://github.com/buildkite/agent/tree/v3.118.1) (2026-02-25)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.118.0...v3.118.1)

### Changed
- Add retry logic to secret getting [#3706](https://github.com/buildkite/agent/pull/3706) (@mcncl)

#### Internal
- Test experiment documentation [#3719](https://github.com/buildkite/agent/pull/3719) (@moskyb)
</details>

## [v6.57.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.56.0...v6.57.0) (2026-02-17)

### Changed
* Update buildkite-agent to v3.118.0 [#1717](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1717) ([renovate[bot]](https://github.com/apps/renovate))

### Fixed
* Fix: add helper to pass down base AMI IDs [#1716](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1716) ([scadu](https://github.com/scadu))

### Internal
* Add changelog entry for the v6.56.0 release [#1715](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1715) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.118.0](https://github.com/buildkite/agent/compare/v3.117.0...v3.118.0) (2026-02-16)

### Added
* Add new `buildkite-agent job update` command to update job timeouts [#3707](https://github.com/buildkite/agent/pull/3707) ([matthewborden](https://github.com/matthewborden))
* Enable setting BUILDKITE_GIT_SUBMODULE with Environment Variables [#3677](https://github.com/buildkite/agent/pull/3677) ([tomowatt](https://github.com/tomowatt))

### Fixed
* chore: Modified mktemp command for tarball extraction on macOS VMs [#3698](https://github.com/buildkite/agent/pull/3698) ([chrisnavar](https://github.com/chrisnavar))

### Internal
* Add public preview description to env BUILDKITE_PULL_REQUEST_USING_MERGE_REFSPEC [#3699](https://github.com/buildkite/agent/pull/3699) ([SorchaAbel](https://github.com/SorchaAbel))
</details>


## [v6.56.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.55.0...v6.56.0) (2026-02-10)

### Changes
* Bump agent scaler to v1.11.0 [#1714](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1714) ([scadu](https://github.com/scadu)) - this version includes support for detecting dangling instances on Windows

### Internal
* Add changelog for v6.55.0 [#1711](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1711) ([scadu](https://github.com/scadu))

## [v6.55.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.54.0...v6.55.0) (2026-02-04)

### Changes
* Update buildkite-agent to v3.117.0 [#1710](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1710) ([renovate[bot]](https://github.com/apps/renovate))
* SUP-2919: Add ScalerManagedPolicyARNs parameter for Lambda execution role [#1683](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1683) ([Mykematt](https://github.com/Mykematt))

### Dependency updates
* Update session-manager-plugin to v1.2.764.0 [#1709](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1709) ([renovate[bot]](https://github.com/apps/renovate))
* Update dependency go to v1.25.6 [#1708](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1708) ([renovate[bot]](https://github.com/apps/renovate))

### Fixed
* Fix disk cleanup for multi-agent instances [#1707](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1707) ([petetomasik](https://github.com/petetomasik))

### Internal
* Update changelog for release v6.54.0 [#1706](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1706) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.117.0](https://github.com/buildkite/agent/tree/v3.117.0) (2026-02-04)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.116.0...v3.117.0)

### Added
- Flag to fetch the diff-base before diffing for `if_changed` [#3689](https://github.com/buildkite/agent/pull/3689) (@DrJosh9000)

### Fixed
- Continue heartbeats while job is stopping [#3694](https://github.com/buildkite/agent/pull/3694) (@DrJosh9000)

### Internal
- Make `bucket-url` optional for cache commands [#3690](https://github.com/buildkite/agent/pull/3690) (@mitchbne)
</details>


## [v6.54.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.53.0...v6.54.0) (2026-01-29)

### Changes
* Update buildkite-agent to v3.116.0 [#1705](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1705) ([renovate[bot]](https://github.com/apps/renovate))
* Update log messages during disk space checks/cleanup ops [#1704](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1704) ([petetomasik](https://github.com/petetomasik))
* Install additional python3.x versions [#1702](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1702) ([petetomasik](https://github.com/petetomasik))

### Internal
* Update changelog to v6.53.0 [#1700](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1700) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.116.0](https://github.com/buildkite/agent/tree/v3.116.0) (2026-01-28)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.115.4...v3.116.0)

### Added
- Support checkout skipping in agent [#3672](https://github.com/buildkite/agent/pull/3672) (@mcncl)
- Add default BoolFlag, BoolTFlag values to descriptions [#3678](https://github.com/buildkite/agent/pull/3678) (@petetomasik)

### Fixed
- Exit with non-zero status if ping or heartbeat fail unrecoverably [#3687](https://github.com/buildkite/agent/pull/3687) (@DrJosh9000)
- Repeated plugins run correct number of times with always-clone-fresh [#3684](https://github.com/buildkite/agent/pull/3684) (@DrJosh9000)
- Fix nil pointer dereference in meta-data get on API timeout [#3682](https://github.com/buildkite/agent/pull/3682) (@lox)

### Changed
- In k8s mode, write BUILDKITE_ENV_FILE to /workspace [#3683](https://github.com/buildkite/agent/pull/3683) (@zhming0)

### Internal
- Refactor plugin config -> envar generation [#3655](https://github.com/buildkite/agent/pull/3655) (@moskyb)
- Dependabot updates: [#3656](https://github.com/buildkite/agent/pull/3656), [#3654](https://github.com/buildkite/agent/pull/3654), [#3662](https://github.com/buildkite/agent/pull/3662), [#3673](https://github.com/buildkite/agent/pull/3673), [#3675](https://github.com/buildkite/agent/pull/3675), [#3680](https://github.com/buildkite/agent/pull/3680), [#3681](https://github.com/buildkite/agent/pull/3681) (@dependabot[bot])

</details>


## [v6.53.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.52.0...v6.53.0) (2026-01-13)

### Changes
* Update buildkite-agent to v3.115.4 [#1699](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1699) ([renovate[bot]](https://github.com/apps/renovate))

### Dependency updates
* Bump golang.org/x/sys from 0.39.0 to 0.40.0 [#1698](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1698) ([dependabot[bot]](https://github.com/apps/dependabot))

### Internal
* Update changelog for upcoming release [#1696](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1696) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.115.4](https://github.com/buildkite/agent/tree/v3.115.4) (2026-01-13)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.115.3...v3.115.4)

### Changed

- Fallback to `/usr/bin/env bash`, when `/bin/bash` does not exist [#3661](https://github.com/buildkite/agent/pull/3661) (@sundbry), [#3667](https://github.com/buildkite/agent/pull/3667) (@zhming0)

### Internal
- Bump various container base image version. [#3669](https://github.com/buildkite/agent/pull/3669), [#3668](https://github.com/buildkite/agent/pull/3668),  [#3667](https://github.com/buildkite/agent/pull/3667) (@dependabot[bot])
</details>


## [v6.52.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.51.0...v6.52.0) (2025-12-18)

### Changes
* Remove support for BuildkiteAgentScalerVersion attribute [#1691](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1691) ([scadu](https://github.com/scadu))
* Update buildkite-agent to v3.115.2 [#1695](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1695) ([renovate[bot]](https://github.com/apps/renovate))

### Fixed
* fix: Signal CloudFormation only if deployed by CloudFormation [#1694](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1694) ([JoeColeman95](https://github.com/JoeColeman95))

### Dependency updates
* Bump golang.org/x/sys from 0.38.0 to 0.39.0 [#1693](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1693) ([dependabot[bot]](https://github.com/apps/dependabot))

### Internal
* Close `<details>` tag in 6.39.0 CHANGELOG.md entry [#1692](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1692) ([huonw](https://github.com/huonw))
* Update changelog for release v6.51.0 [#1690](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1690) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.115.2](https://github.com/buildkite/agent/tree/v3.115.2) (2025-12-18)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.115.1...v3.115.2)

### Fixed
- Try to avoid overriding BUILDKITE_PLUGINS_ALWAYS_CLONE_FRESH with false [#3644](https://github.com/buildkite/agent/pull/3644) (@DrJosh9000)
- SUP-5826: Remove experiment from 'env' command [#3635](https://github.com/buildkite/agent/pull/3635) (@Mykematt)

### Internal
- Nested-loop jitter structure for log processing [#3645](https://github.com/buildkite/agent/pull/3645) (@DrJosh9000)
- Add E2E test for Azure Blob storage [#3642](https://github.com/buildkite/agent/pull/3642) (@DrJosh9000)
- PB-1007: add e2e test for gcs artifact upload/download [#3633](https://github.com/buildkite/agent/pull/3633) (@zhming0)
- PB-1025: improve e2e test DevEX [#3634](https://github.com/buildkite/agent/pull/3634) (@zhming0)

### Dependency updates
- chore(deps): bump zstash to v0.7.0 [#3632](https://github.com/buildkite/agent/pull/3632) (@wolfeidau)
- build(deps): bump the cloud-providers group with 2 updates [#3638](https://github.com/buildkite/agent/pull/3638) (@dependabot[bot])
- build(deps): bump the otel group with 5 updates [#3637](https://github.com/buildkite/agent/pull/3637) (@dependabot[bot])
- build(deps): bump github.com/DataDog/datadog-go/v5 from 5.8.1 to 5.8.2 [#3639](https://github.com/buildkite/agent/pull/3639) (@dependabot[bot])
- build(deps): bump the container-images group across 5 directories with 1 update [#3640](https://github.com/buildkite/agent/pull/3640) (@dependabot[bot])
- build(deps): bump docker/library/golang from `cf1272d` to `54528d1` in /.buildkite in the container-images group across 1 directory [#3641](https://github.com/buildkite/agent/pull/3641) (@dependabot[bot])
</details>


## [v6.51.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.50.0...v6.51.0) (2025-12-12)

### Changed
* Update buildkite/lifecycled to v3.5.0 [#1687](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1687) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite-agent to v3.115.1 [#1685](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1685) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite-agent to v3.115.0 [#1684](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1684) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite-agent to v3.114.1 [#1682](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1682) ([renovate[bot]](https://github.com/apps/renovate))
* chore(deps): update buildkite plugin docker-compose to v5.12.1 [#1680](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1680) ([renovate[bot]](https://github.com/apps/renovate))

### Added
* Add configurable Docker garbage collection [#1659](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1659) ([JoeColeman95](https://github.com/JoeColeman95))

### Internal
* fix: ensure AMI metadata is set for copy step when builds are skipped [#1689](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1689) ([scadu](https://github.com/scadu))
* Fix versions.ps1 matching in Renovate config [#1688](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1688) ([scadu](https://github.com/scadu))
* Fix Renovate for tooling using versions.{sh,ps1} scripts [#1686](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1686) ([scadu](https://github.com/scadu))
* Do not rebuild Stack AMI when not needed [#1681](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1681) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.115.1](https://github.com/buildkite/agent/tree/v3.115.1) (2025-12-12)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.115.0...v3.115.1)

### Fixes
- PS-1491: Fix double retry issue for k8s mode bootstrap [#3628](https://github.com/buildkite/agent/pull/3628) (@zhming0)

### Internal
- PB-1023: remove old kubernetes bootstrap setup [#3629](https://github.com/buildkite/agent/pull/3629) (@zhming0)
- chore(deps): update zstash to v0.6.0 and update progress callback [#3630](https://github.com/buildkite/agent/pull/3630) (@wolfeidau)
- feat: add support for concurrent save and restore operations [#3627](https://github.com/buildkite/agent/pull/3627) (@wolfeidau)

## [v3.115.0](https://github.com/buildkite/agent/tree/v3.115.0) (2025-12-10)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.114.1...v3.115.0)

### Added
- `--changed-files-path` for pipeline upload, which allows users to specify a list of files changed for `if_changed` computation [#3620](https://github.com/buildkite/agent/pull/3620) (@pyrocat101)

### Fixes
- Further fixes to custom bucket artifact uploads/downloads [#3615](https://github.com/buildkite/agent/pull/3615) (@moskyb)

## Internal
- Dependabot updates [#3618](https://github.com/buildkite/agent/pull/3618) [#3619](https://github.com/buildkite/agent/pull/3619) [#3622](https://github.com/buildkite/agent/pull/3622) [#3623](https://github.com/buildkite/agent/pull/3623) [#3621](https://github.com/buildkite/agent/pull/3621) (@dependabot[bot])

## [v3.114.1](https://github.com/buildkite/agent/tree/v3.114.1) (2025-12-05)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.114.0...v3.114.1)

### Fixed
- Fix issue where artifacts uploaded to customer-managed s3 buckets could not be downloaded [#3607](https://github.com/buildkite/agent/pull/3607) (@moskyb)

### Internal
- Add an end-to-end testing framework! [#3611](https://github.com/buildkite/agent/pull/3611) [#3610](https://github.com/buildkite/agent/pull/3610) [#3609](https://github.com/buildkite/agent/pull/3609) [#3608](https://github.com/buildkite/agent/pull/3608) [#3606](https://github.com/buildkite/agent/pull/3606) [#3604](https://github.com/buildkite/agent/pull/3604) [#3599](https://github.com/buildkite/agent/pull/3599) (@DrJosh9000)
- Dependency updates [#3601](https://github.com/buildkite/agent/pull/3601) [#3600](https://github.com/buildkite/agent/pull/3600) (@dependabot[bot])
- Update MIME types [#3603](https://github.com/buildkite/agent/pull/3603) (@DrJosh9000)

</details>

## [v6.50.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.49.0...v6.50.0) (2025-11-26)

### Changed
* Handle missing Docker config in disk space check by @JoeColeman95 in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1679

### Internal
* Update changelog for the v6.49.0 release by @scadu in https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1678

## [v6.49.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.48.0...v6.49.0) (2025-11-25)

### Changed
* Update buildkite-agent to v3.114.0 [#1677](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1677) ([renovate[bot]](https://github.com/apps/renovate))
* Update ecr plugin to v2.11.0 [#1672](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1672) ([petetomasik](https://github.com/petetomasik))

### Added
* Add BuildkiteQueue and AgentsPerInstance tags to Agent Autoscaling groups [#1675](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1675) ([fd-jonathanlinn](https://github.com/fd-jonathanlinn))

### Internal
* chore: add a pr template [#1674](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1674) ([mcncl](https://github.com/mcncl))
* Update changelog for upcoming release v6.48.0 [#1670](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1670) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.114.0](https://github.com/buildkite/agent/tree/v3.114.0) (2025-11-25)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.113.0...v3.114.0)

### Added
- feat: add agent metadata to OTEL trace attributes [#3587](https://github.com/buildkite/agent/pull/3587) (@pyrocat101)

### Fixed
- Fix for the agent sometimes failing to disconnect properly when exiting - agent pool: Send error after disconnecting [#3596](https://github.com/buildkite/agent/pull/3596) (@DrJosh9000)

### Internal
- internal/redact: Add another test with minor cleanup [#3591](https://github.com/buildkite/agent/pull/3591) (@DrJosh9000)
- Run gofumpt as part of CI [#3589](https://github.com/buildkite/agent/pull/3589) (@moskyb)

### Dependency updates
- build(deps): bump the cloud-providers group with 7 updates [#3593](https://github.com/buildkite/agent/pull/3593) (@dependabot[bot])
- build(deps): bump the container-images group across 5 directories with 1 update [#3594](https://github.com/buildkite/agent/pull/3594) (@dependabot[bot])
- build(deps): bump the container-images group across 1 directory with 2 updates [#3595](https://github.com/buildkite/agent/pull/3595) (@dependabot[bot])
- build(deps): bump golang.org/x/crypto from 0.44.0 to 0.45.0 [#3590](https://github.com/buildkite/agent/pull/3590) (@dependabot[bot])

</details>


## [v6.48.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.47.0...v6.48.0) (2025-11-19)

### Changed

* Update buildkite-agent to v3.113.0 [#1662](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1662) ([renovate[bot]](https://github.com/apps/renovate))

### Added

* Add option to create VPC endpoints [#1665](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1665) ([scadu](https://github.com/scadu))
* Custom Instance Roles [#1660](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1660) ([JoeColeman95](https://github.com/JoeColeman95))
* Add InstanceScaleInProtection parameter to stack [#1666](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1666) ([JoeColeman95](https://github.com/JoeColeman95))


### Internal
* Actually make base images private [#1658](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1658) ([scadu](https://github.com/scadu))
* Make base AMI private [#1657](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1657) ([scadu](https://github.com/scadu))
* Revert "Don't rebuild Stack AMI when not needed" [#1669](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1669) ([scadu](https://github.com/scadu))
* Fix: skip publish when only templates change [#1664](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1664) ([scadu](https://github.com/scadu))
* Fix Stack AMI builds [#1663](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1663) ([scadu](https://github.com/scadu))
* Don't rebuild Stack AMI when not needed [#1661](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1661) ([scadu](https://github.com/scadu))
* Update changelog for upcoming release v6.47.0 [#1655](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1655) ([scadu](https://github.com/scadu))

<details>
<summary>Agent Changelog</summary>

### [`v3.113.0`](https://redirect.github.com/buildkite/agent/blob/HEAD/CHANGELOG.md#v31130-2025-11-18)

[Compare Source](https://redirect.github.com/buildkite/agent/compare/v3.112.0...v3.113.0)

[Full Changelog](https://redirect.github.com/buildkite/agent/compare/v3.112.0...v3.113.0)

##### Added

* Add Prometheus /metrics handler and some basic metrics [#&#8203;3576](https://redirect.github.com/buildkite/agent/pull/3576) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Fixed

* Fix the pipeline upload --reject-secrets flag not rejecting secrets [#&#8203;3580](https://redirect.github.com/buildkite/agent/pull/3580) ([@&#8203;moskyb](https://redirect.github.com/moskyb))
* Fix idle tracking for agents that never received jobs [#&#8203;3579](https://redirect.github.com/buildkite/agent/pull/3579) ([@&#8203;scadu](https://redirect.github.com/scadu))

##### Internal

* Clarify agent idlemonitor states in comment [#&#8203;3582](https://redirect.github.com/buildkite/agent/pull/3582) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))
* Put secret scan error into exit message [#&#8203;3581](https://redirect.github.com/buildkite/agent/pull/3581) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Dependency updates

* build(deps): bump the golang-x group with 3 updates [#&#8203;3583](https://redirect.github.com/buildkite/agent/pull/3583) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
* build(deps): bump the cloud-providers group with 7 updates [#&#8203;3584](https://redirect.github.com/buildkite/agent/pull/3584) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])

### [`v3.112.0`](https://redirect.github.com/buildkite/agent/blob/HEAD/CHANGELOG.md#v31130-2025-11-18)

[Compare Source](https://redirect.github.com/buildkite/agent/compare/v3.111.0...v3.112.0)

[Full Changelog](https://redirect.github.com/buildkite/agent/compare/v3.112.0...v3.113.0)

##### Added

* Add Prometheus /metrics handler and some basic metrics [#&#8203;3576](https://redirect.github.com/buildkite/agent/pull/3576) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Fixed

* Fix the pipeline upload --reject-secrets flag not rejecting secrets [#&#8203;3580](https://redirect.github.com/buildkite/agent/pull/3580) ([@&#8203;moskyb](https://redirect.github.com/moskyb))
* Fix idle tracking for agents that never received jobs [#&#8203;3579](https://redirect.github.com/buildkite/agent/pull/3579) ([@&#8203;scadu](https://redirect.github.com/scadu))

##### Internal

* Clarify agent idlemonitor states in comment [#&#8203;3582](https://redirect.github.com/buildkite/agent/pull/3582) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))
* Put secret scan error into exit message [#&#8203;3581](https://redirect.github.com/buildkite/agent/pull/3581) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Dependency updates

* build(deps): bump the golang-x group with 3 updates [#&#8203;3583](https://redirect.github.com/buildkite/agent/pull/3583) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
* build(deps): bump the cloud-providers group with 7 updates [#&#8203;3584](https://redirect.github.com/buildkite/agent/pull/3584) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])

</details>

## [v6.47.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.46.0...v6.47.0) (2025-11-12)

### Fixed

* fix(aws-stack): add BuildkiteTerminateInstanceOnDiskFull to ParameterGroups and Windows env [#1635](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1635) ([ivannalisetska](https://github.com/ivannalisetska))
* Add missing params to ParameterGroups [#1637](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1637) ([petetomasik](https://github.com/petetomasik))

### Added

* Add support for arm64 buildkite-agent-scaler [#1653](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1653) ([scadu](https://github.com/scadu))
* Add new param for S3 secrets plugin [#1638](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1638) ([petetomasik](https://github.com/petetomasik))

### Internal

* Move versioning and update renovate config [#1654](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1654) ([JoeColeman95](https://github.com/JoeColeman95))
* Separate cleanup of CFn stacks & service roles [#1650](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1650) ([lucaswilric](https://github.com/lucaswilric))
* Missed a usage when renaming 'deleted_counter' [#1651](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1651) ([lucaswilric](https://github.com/lucaswilric))
* Deregister old, private AMIs - unless they are shared with other AWS accounts [#1648](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1648) ([lucaswilric](https://github.com/lucaswilric))
* Add centralized version management with Renovate automation [#1639](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1639) ([JoeColeman95](https://github.com/JoeColeman95))
* chore(deps): update buildkite-agent to v3.111.0 [#1636](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1636) ([renovate[bot]](https://github.com/apps/renovate))
* Update changelog for v6.46.0 release [#1634](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1634) ([scadu](https://github.com/scadu))

### Dependencies

* chore(deps): bump golang.org/x/sys from 0.37.0 to 0.38.0 [#1649](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1649) ([dependabot[bot]](https://github.com/apps/dependabot))
* chore(deps): update dependency go to v1.25.4 [#1641](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1641) ([renovate[bot]](https://github.com/apps/renovate))
* chore(deps): update docker/compose to v2.40.3 [#1644](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1644) ([renovate[bot]](https://github.com/apps/renovate))
* chore(deps): update session-manager-plugin to v1.2.707.0 [#1642](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1642) ([renovate[bot]](https://github.com/apps/renovate))
* chore(deps): update goss-org/goss to v0.4.9 [#1645](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1645) ([renovate[bot]](https://github.com/apps/renovate))
* chore(deps): update docker/buildx to v0.29.1 [#1647](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1647) ([renovate[bot]](https://github.com/apps/renovate))
* Update aws-cli to v2.31.32 [#1640](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1640) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite/lifecycled to v3.4.0 [#1646](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1646) ([renovate[bot]](https://github.com/apps/renovate))
* Update buildkite plugin docker-compose to v5.12.0 [#1643](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1643) ([renovate[bot]](https://github.com/apps/renovate))

## [v6.46.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.45.0...v6.46.0) (2025-11-04)

## Changed

- chore(deps): update buildkite-agent to v3.110.0 [#1632](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1632) ([renovate[bot]](https://github.com/apps/renovate))

## Internal

- chore: remove notes from Renovate's PR [#1633](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1633) ([scadu](https://github.com/scadu))
- Fix Renovate custom manager for buildkite-agent [#1631](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1631) ([scadu](https://github.com/scadu))
- chore(deps): update buildkite plugin docker-compose to v5.11.0 [#1626](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1626) ([renovate[bot]](https://github.com/apps/renovate))
- chore: remove unused workflow file [#1628](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1628) ([mcncl](https://github.com/mcncl))

<details>
<summary>Agent Changelog</summary>

### [`v3.110.0`](https://redirect.github.com/buildkite/agent/blob/HEAD/CHANGELOG.md#v31100-2025-10-22)

[Compare Source](https://redirect.github.com/buildkite/agent/compare/v3.109.1...v3.110.0)

[Full Changelog](https://redirect.github.com/buildkite/agent/compare/v3.109.1...v3.110.0)

##### Added

- Configurable chunks interval [#&#8203;3521](https://redirect.github.com/buildkite/agent/pull/3521) ([@&#8203;catkins](https://redirect.github.com/catkins))
- Inject OpenTelemetry context to all child processes [#&#8203;3548](https://redirect.github.com/buildkite/agent/pull/3548) ([@&#8203;zhming0](https://redirect.github.com/zhming0))
  - This is done using [environment variables](https://opentelemetry.io/docs/specs/otel/context/env-carriers/). This may interfere with existing OTel environment variables if they are manually added some other way.
- Add --literal and --delimiter flags to artifact upload [#&#8203;3543](https://redirect.github.com/buildkite/agent/pull/3543) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Changed

Various improvements and fixes to do with signal and cancel grace periods, and signal handling, most notably:

- When cancelling a job, the timeout before sending a SIGKILL to the job has changed from cancel-grace-period to signal-grace-period (`--signal-grace-period-seconds` flag, `BUILDKITE_SIGNAL_GRACE_PERIOD_SECONDS` env var) to allow the agent some extra time to upload job logs and mark the job as finished. By default, signal-grace-period is 1 second shorter than cancel-grace-period. You may wish to increase cancel-grace-period accordingly.
- When SIGQUIT is handled by the bootstrap, the exit code is now 131, and it no longer dumps a stacktrace.
- The recently-added `--kubernetes-log-collection-grace-period` flag is now deprecated. Instead, use `--cancel-grace-period`.
- When running the agent interactively, you can now Ctrl-C a third time to exit immediately.
- In Kubernetes mode, the agent now begins shutting down on the first SIGTERM. The kubernetes-bootstrap now swallows SIGTERM with a logged message, and waits for the agent container to send an interrupt.
- When the agent is cancelling jobs because it is stopping, all jobs start cancellation simultaneously. This allows the agent to exit sooner when multiple workers (`--spawn` flag) are used.
  See [#&#8203;3549](https://redirect.github.com/buildkite/agent/pull/3549), [#&#8203;3547](https://redirect.github.com/buildkite/agent/pull/3547), [#&#8203;3534](https://redirect.github.com/buildkite/agent/pull/3534) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Fixed

- Refresh checkout root file handle after checkout hook [#&#8203;3546](https://redirect.github.com/buildkite/agent/pull/3546) ([@&#8203;zhming0](https://redirect.github.com/zhming0))
- Bump zzglob to v0.4.2 to fix uploading artifact paths containing `~` [#&#8203;3539](https://redirect.github.com/buildkite/agent/pull/3539) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Internal

- Docs: Add examples for step update commands for priority and notify attributes [#&#8203;3532](https://redirect.github.com/buildkite/agent/pull/3532) ([@&#8203;tomowatt](https://redirect.github.com/tomowatt))
- Docs: Update URLs in agent cfg comments [#&#8203;3536](https://redirect.github.com/buildkite/agent/pull/3536) ([@&#8203;petetomasik](https://redirect.github.com/petetomasik))

##### Dependency updates

- Upgrade Datadog-go to v5.8.1 to work around mod checksum issues [#&#8203;3538](https://redirect.github.com/buildkite/agent/pull/3538) ([@&#8203;dannyfallon](https://redirect.github.com/dannyfallon))
- build(deps): bump the container-images group across 3 directories with 2 updates [#&#8203;3545](https://redirect.github.com/buildkite/agent/pull/3545) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump gopkg.in/DataDog/dd-trace-go.v1 from 1.74.6 to 1.74.7 [#&#8203;3544](https://redirect.github.com/buildkite/agent/pull/3544) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump github.com/gofrs/flock from 0.12.1 to 0.13.0 [#&#8203;3523](https://redirect.github.com/buildkite/agent/pull/3523) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump docker/library/golang from 1.24.8 to 1.24.9 in /.buildkite in the container-images group across 1 directory [#&#8203;3542](https://redirect.github.com/buildkite/agent/pull/3542) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump the cloud-providers group across 1 directory with 6 updates [#&#8203;3541](https://redirect.github.com/buildkite/agent/pull/3541) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump the container-images group across 3 directories with 1 update [#&#8203;3540](https://redirect.github.com/buildkite/agent/pull/3540) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump the golang-x group with 5 updates [#&#8203;3525](https://redirect.github.com/buildkite/agent/pull/3525) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])

### [`v3.109.1`](https://redirect.github.com/buildkite/agent/blob/HEAD/CHANGELOG.md#v31100-2025-10-22)

[Compare Source](https://redirect.github.com/buildkite/agent/compare/v3.109.0...v3.109.1)

[Full Changelog](https://redirect.github.com/buildkite/agent/compare/v3.109.1...v3.110.0)

##### Added

- Configurable chunks interval [#&#8203;3521](https://redirect.github.com/buildkite/agent/pull/3521) ([@&#8203;catkins](https://redirect.github.com/catkins))
- Inject OpenTelemetry context to all child processes [#&#8203;3548](https://redirect.github.com/buildkite/agent/pull/3548) ([@&#8203;zhming0](https://redirect.github.com/zhming0))
  - This is done using [environment variables](https://opentelemetry.io/docs/specs/otel/context/env-carriers/). This may interfere with existing OTel environment variables if they are manually added some other way.
- Add --literal and --delimiter flags to artifact upload [#&#8203;3543](https://redirect.github.com/buildkite/agent/pull/3543) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Changed

Various improvements and fixes to do with signal and cancel grace periods, and signal handling, most notably:

- When cancelling a job, the timeout before sending a SIGKILL to the job has changed from cancel-grace-period to signal-grace-period (`--signal-grace-period-seconds` flag, `BUILDKITE_SIGNAL_GRACE_PERIOD_SECONDS` env var) to allow the agent some extra time to upload job logs and mark the job as finished. By default, signal-grace-period is 1 second shorter than cancel-grace-period. You may wish to increase cancel-grace-period accordingly.
- When SIGQUIT is handled by the bootstrap, the exit code is now 131, and it no longer dumps a stacktrace.
- The recently-added `--kubernetes-log-collection-grace-period` flag is now deprecated. Instead, use `--cancel-grace-period`.
- When running the agent interactively, you can now Ctrl-C a third time to exit immediately.
- In Kubernetes mode, the agent now begins shutting down on the first SIGTERM. The kubernetes-bootstrap now swallows SIGTERM with a logged message, and waits for the agent container to send an interrupt.
- When the agent is cancelling jobs because it is stopping, all jobs start cancellation simultaneously. This allows the agent to exit sooner when multiple workers (`--spawn` flag) are used.
  See [#&#8203;3549](https://redirect.github.com/buildkite/agent/pull/3549), [#&#8203;3547](https://redirect.github.com/buildkite/agent/pull/3547), [#&#8203;3534](https://redirect.github.com/buildkite/agent/pull/3534) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Fixed

- Refresh checkout root file handle after checkout hook [#&#8203;3546](https://redirect.github.com/buildkite/agent/pull/3546) ([@&#8203;zhming0](https://redirect.github.com/zhming0))
- Bump zzglob to v0.4.2 to fix uploading artifact paths containing `~` [#&#8203;3539](https://redirect.github.com/buildkite/agent/pull/3539) ([@&#8203;DrJosh9000](https://redirect.github.com/DrJosh9000))

##### Internal

- Docs: Add examples for step update commands for priority and notify attributes [#&#8203;3532](https://redirect.github.com/buildkite/agent/pull/3532) ([@&#8203;tomowatt](https://redirect.github.com/tomowatt))
- Docs: Update URLs in agent cfg comments [#&#8203;3536](https://redirect.github.com/buildkite/agent/pull/3536) ([@&#8203;petetomasik](https://redirect.github.com/petetomasik))

##### Dependency updates

- Upgrade Datadog-go to v5.8.1 to work around mod checksum issues [#&#8203;3538](https://redirect.github.com/buildkite/agent/pull/3538) ([@&#8203;dannyfallon](https://redirect.github.com/dannyfallon))
- build(deps): bump the container-images group across 3 directories with 2 updates [#&#8203;3545](https://redirect.github.com/buildkite/agent/pull/3545) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump gopkg.in/DataDog/dd-trace-go.v1 from 1.74.6 to 1.74.7 [#&#8203;3544](https://redirect.github.com/buildkite/agent/pull/3544) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump github.com/gofrs/flock from 0.12.1 to 0.13.0 [#&#8203;3523](https://redirect.github.com/buildkite/agent/pull/3523) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump docker/library/golang from 1.24.8 to 1.24.9 in /.buildkite in the container-images group across 1 directory [#&#8203;3542](https://redirect.github.com/buildkite/agent/pull/3542) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump the cloud-providers group across 1 directory with 6 updates [#&#8203;3541](https://redirect.github.com/buildkite/agent/pull/3541) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump the container-images group across 3 directories with 1 update [#&#8203;3540](https://redirect.github.com/buildkite/agent/pull/3540) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])
- build(deps): bump the golang-x group with 5 updates [#&#8203;3525](https://redirect.github.com/buildkite/agent/pull/3525) ([@&#8203;dependabot](https://redirect.github.com/dependabot)\[bot])

### [`v3.109.0`](https://redirect.github.com/buildkite/agent/blob/HEAD/CHANGELOG.md#v31091-2025-10-15)

[Compare Source](https://redirect.github.com/buildkite/agent/compare/v3.108.0...v3.109.0)

[Full Changelog](https://redirect.github.com/buildkite/agent/compare/v3.109.0...v3.109.1)

##### Fixed

- Pass aws config to ec2 client for fetching tags [#&#8203;3529](https://redirect.github.com/buildkite/agent/pull/3529) ([@&#8203;migueleliasweb](https://redirect.github.com/migueleliasweb))
- PS-1245: Fix artifact search output format escape sequence handling [#&#8203;3522](https://redirect.github.com/buildkite/agent/pull/3522) ([@&#8203;zhming0](https://redirect.github.com/zhming0))
- Fix inconsistency in artifact search --format flag documentation [#&#8203;3520](https://redirect.github.com/buildkite/agent/pull/3520) ([@&#8203;ivannalisetska](https://redirect.github.com/ivannalisetska))

</details>

## [v6.45.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.44.0...v6.45.0) (2025-10-31)

## Changed

- chore(deps): update dependency go to v1.25.3 by @renovate[bot] in #1609
- stack_deployed_by > stack-deployed-by by @JoeColeman95 in #1624
- Bumping AWS CLI version to 2.31.26 by @JoeColeman95 in #1625
- Update changelog for v6.44.0 release by @JoeColeman95 in #1623

## [v6.44.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.44.0) (2025-10-31)

## Changed

- chore: bump agent to v3.108.0 by @mcncl in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1613>
- chore(deps): bump golang.org/x/sys from 0.36.0 to 0.37.0 by @dependabot[bot] in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1616>
- Adding `stack_deployed_by` and updating README by @JoeColeman95 in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1622>

## Fixed

- Fix typo'd claim by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1617>
- Fix failure scenarios when EC2 metadata service unavailable by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1620>

## Documentation

- Update changelog for v6.43.0 release by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1615>

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.43.0...v6.44.0)

<details>

  <summary><h3>Agent Changelog</h3></summary>

## [v3.108.0](https://github.com/buildkite/agent/tree/v3.108.0) (2025-10-02)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.107.2...v3.108.0)

### Added

- Ability to checkout subdirectories of Plugins [#3488](https://github.com/buildkite/agent/pull/3488) (@tomowatt)
- Better env var for disabling if_changed [#3501](https://github.com/buildkite/agent/pull/3501) (@DrJosh9000)
- Add plugins-always-clone-fresh to config, CLI start [#3429](https://github.com/buildkite/agent/pull/3429) (@petetomasik)

### Fixed

- Fix log collection stopping too early on SIGTERM in Kubernetes [#3500](https://github.com/buildkite/agent/pull/3500) (@scadu)
- Update gopsutils to 4.25.8 [#3499](https://github.com/buildkite/agent/pull/3499) (@ladd)
- Remove debugging log line [#3496](https://github.com/buildkite/agent/pull/3496) (@DrJosh9000)
- Set e.checkoutRoot even if checkout phase is disabled [#3493](https://github.com/buildkite/agent/pull/3493) (@DrJosh9000)

### Internal

- Simplify secret tests [#3484](https://github.com/buildkite/agent/pull/3484) (@moskyb)

### Dependency updates

- build(deps): bump the container-images group across 5 directories with 1 update [#3505](https://github.com/buildkite/agent/pull/3505) (@dependabot[bot])
- build(deps): bump github.com/DataDog/datadog-go/v5 from 5.6.0 to 5.8.0 [#3504](https://github.com/buildkite/agent/pull/3504) (@dependabot[bot])
- build(deps): bump cloud.google.com/go/compute/metadata from 0.8.4 to 0.9.0 [#3506](https://github.com/buildkite/agent/pull/3506) (@dependabot[bot])
- build(deps): bump the cloud-providers group with 5 updates [#3503](https://github.com/buildkite/agent/pull/3503) (@dependabot[bot])
- build(deps): bump rexml from 3.3.9 to 3.4.2 [#3494](https://github.com/buildkite/agent/pull/3494) (@dependabot[bot])
- build(deps): bump cloud.google.com/go/compute/metadata from 0.8.0 to 0.8.4 [#3489](https://github.com/buildkite/agent/pull/3489) (@dependabot[bot])
- build(deps): bump the cloud-providers group across 1 directory with 3 updates [#3490](https://github.com/buildkite/agent/pull/3490) (@dependabot[bot])
- build(deps): bump the container-images group across 4 directories with 1 update [#3491](https://github.com/buildkite/agent/pull/3491) (@dependabot[bot])
- build(deps): bump the container-images group across 1 directory with 2 updates [#3492](https://github.com/buildkite/agent/pull/3492) (@dependabot[bot])

</details>

## [v6.43.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.43.0) (2025-10-09)

## Changed

- Add signing parameters to cfn template by @moskyb in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1263>

## Fixed

- Fix/disable EnableECRCredentialHelper parameter by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1614>

## Documentation

- Update changelog for v6.42.0 release by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1612>

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.42.0...v6.43.0)

## [v6.42.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.6...v6.42.0) (2025-10-07)

### Changed

- Cleanup base AMI build logic by @scadu in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1597>
- Fix missing refresh_authorized_keys.timer by @scadu in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1604>
- Allow ECR Credential Helper to be disabled by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1600>
- Support cross-account SSM Parameter Store paths by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1605>
- Allow configurable Docker default bridge networks by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1608>
- Support arm64 arch for Lambda functions by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1606>

### Internal

- Update golang Docker tag to v1.25 by @renovate[bot] in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1610>
- Updates to clarify `BootstrapScriptUrl` and `AgentEnvFileUrl` Stack params by @petetomasik in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1611>
- Update changelog for v6.41.6 release [#1602](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1602) ([scadu](https://github.com/scadu))

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.6...v6.42.0)

## [v6.41.6](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.5...v6.41.6) (2025-09-24)

### Changed

- Update buildkite-agent to v3.107.2 [#1601](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1601) ([renovate[bot]](https://github.com/apps/renovate))

### Documentation

- CF template: Improve description clarity [#1568](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1568) ([scadu](https://github.com/scadu))
- Update changelog for v6.41.5 release [#1596](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1596) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.107.2](https://github.com/buildkite/agent/tree/v3.107.2) (2025-09-24)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.107.1...v3.107.2)

### Fixed

- Remove debugging log line [#3496](https://github.com/buildkite/agent/pull/3496) (@DrJosh9000)

</details>

## [v6.41.5](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.4...v6.41.5) (2025-09-22)

### Changed

- Update buildkite-agent to v3.107.0 [#1591](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1591) ([renovate[bot]](https://github.com/apps/renovate))

### Internal

- Update changelog for v6.41.4 release [#1589](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1589) ([scadu](https://github.com/scadu))
- Temporarily remove build conditional for base AMI [#1595](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1595) ([scadu](https://github.com/scadu))
- Fix: base AMI lookup [#1594](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1594) ([scadu](https://github.com/scadu))
- Simplify base AMI build logic [#1593](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1593) ([scadu](https://github.com/scadu))
- Don't rebuild base image on plugin update [#1590](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1590) ([scadu](https://github.com/scadu))

<details>

  <summary><h3>Agent Changelog</h3></summary>

## [v3.107.0](https://github.com/buildkite/agent/tree/v3.107.0) (2025-09-18)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.106.0...v3.107.0)

### Added

- Added ability to fetch multiple secrets in a single call [#3483](https://github.com/buildkite/agent/pull/3483) (@moskyb)
- Experiment for propagating agent config env vars [#3471](https://github.com/buildkite/agent/pull/3471) (@DrJosh9000)
- `oidc request-token` can now output in a GCP Workload Federation-compatible format [#3480](https://github.com/buildkite/agent/pull/3480) (@moskyb)

### Changed

- Update docs for apply-if-changed information with agent minimum version [#3485](https://github.com/buildkite/agent/pull/3485) (@Damilola-obasa)

### Internal

- Use the go.mod tool block for more tools [#3481](https://github.com/buildkite/agent/pull/3481) (@DrJosh9000)
- Update shellwords to v1.0.1, relax Go version directive [#3464](https://github.com/buildkite/agent/pull/3464) (@moskyb)
- build(deps): bump the container-images group across 5 directories with 1 update [#3478](https://github.com/buildkite/agent/pull/3478) (@dependabot[bot])
- Split Dependabot container updates [#3477](https://github.com/buildkite/agent/pull/3477) (@DrJosh9000)

</details>

## [v6.41.4](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.3...v6.41.4) (2025-09-17)

- Security fix: update secrets plugin to v2.7.0 [#1588](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1588) ([scadu](https://github.com/scadu))

and this project adheres to [Semantic Versioning](http://semver.org/spec/v2.0.0.html).

## [v6.41.3](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.2...v6.41.3) (2025-09-16)

### Changed

- chore(deps): update buildkite-agent to v3.106.0 [#1586](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1586) ([renovate[bot]](https://github.com/apps/renovate))
- Allow DisableScaleIn to be configured from Stack [#1583](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1583) ([petetomasik](https://github.com/petetomasik))
- Bump s3-secrets-hook plugin [#1577](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1577) ([lizrabuya](https://github.com/lizrabuya))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.106.0](https://github.com/buildkite/agent/tree/v3.106.0) (2025-09-15)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.105.0...v3.106.0)

### Changed

- Support upcoming `secrets` pipeline syntax (currently in private preview) [#3453](https://github.com/buildkite/agent/pull/3453) (@matthewborden)
- Better plugin and hook path checks [#3445](https://github.com/buildkite/agent/pull/3445) (@DrJosh9000)

</details>

## [v6.41.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.41.2) (2025-09-11)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.1...v6.41.2)

### Changed

- Update agent version to 3.105.0 [#1580](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1580) (@jonathanly)
- Configurable CpuCredits parameter for T-class instances [#1574](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1574) (@petetomasik)
- Allow scheduled scale up/down actions for MinSize [#1575](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1575) (@petetomasik)

### Internal

- chore(deps): bump golang.org/x/sys from 0.35.0 to 0.36.0 [#1573](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1573) (@dependabot[bot])
- fix: align Go version with go.mod [#1579](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1579) (@scadu)
- Fix base AMI hash calculation [#1578](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1578) (@scadu)
- Fix base AMI hash calculation mismatch [#1576](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1576) (@scadu)

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.105.0](https://github.com/buildkite/agent/tree/v3.105.0) (2025-09-10)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.104.0...v3.105.0)

### Fixed

- PS-1101: refresh Executor config for Job API env change in polyglot hook [#3467](https://github.com/buildkite/agent/pull/3467) (@zhming0)
- PB-610: fix hook environment variable unable to propagate via bk-agent env set [#3466](https://github.com/buildkite/agent/pull/3466) (@zhming0)

### Added

- Support agent checkout on pull request merge refspecs [#3436](https://github.com/buildkite/agent/pull/3436) (@jonathanly)

### Internal

- Lower Go containers back to 1.24 [#3468](https://github.com/buildkite/agent/pull/3468) (@DrJosh9000)
- Add replacer fuzz test corpus to repo, with fix [#3448](https://github.com/buildkite/agent/pull/3448) (@DrJosh9000)
- Re-add test race detection, and skip a known-racy test under the race regime [#3452](https://github.com/buildkite/agent/pull/3452) (@moskyb)
- Dependancy updates: [#3463](https://github.com/buildkite/agent/pull/3463), [#3465](https://github.com/buildkite/agent/pull/3465), [#3462](https://github.com/buildkite/agent/pull/3462) ,[#3457](https://github.com/buildkite/agent/pull/3457), [#3460](https://github.com/buildkite/agent/pull/3460), [#3456](https://github.com/buildkite/agent/pull/3456), [#3454](https://github.com/buildkite/agent/pull/3454) (@dependabot[bot])

</details>

## [v6.41.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.41.0...v6.41.1) (2025-09-08)

- Update agent version to 3.104.0 [#1570](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1570) ([matthewborden](https://github.com/matthewborden))
- Add build purge option on disk full for Buildkite agents [#1567](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1567) ([JoeColeman95](https://github.com/JoeColeman95))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.104.0](https://github.com/buildkite/agent/tree/v3.104.0) (2025-09-05)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.103.1...v3.104.0)

### Security

- Automatically redact OIDC tokens in logs [#3450](https://github.com/buildkite/agent/pull/3450) (@matthewborden)

### Added

- Allow multiple pipeline files for upload [#3431](https://github.com/buildkite/agent/pull/3431) (@DrJosh9000)

### Changed

- Promote use-zzglob experiment to default [#3428](https://github.com/buildkite/agent/pull/3428) (@DrJosh9000)

### Fixed

- Ensure bootstrap waits for signal propagation before exiting [#3443](https://github.com/buildkite/agent/pull/3443) (@moskyb)
- Fix experiment promotion message [#3432](https://github.com/buildkite/agent/pull/3432) (@DrJosh9000)

### Internal

- Add disclosures/credits to PR template [#3433](https://github.com/buildkite/agent/pull/3433) (@DrJosh9000)
- Fix code owners [#3422](https://github.com/buildkite/agent/pull/3422) (@zhming0)
- Dependency updates [#3437](https://github.com/buildkite/agent/pull/3437), [#3438](https://github.com/buildkite/agent/pull/3438), [#3442](https://github.com/buildkite/agent/pull/3442), [#3441](https://github.com/buildkite/agent/pull/3441), [#3435](https://github.com/buildkite/agent/pull/3435), [#3425](https://github.com/buildkite/agent/pull/3425), [#3423](https://github.com/buildkite/agent/pull/3423), [#3426](https://github.com/buildkite/agent/pull/3426), [#3427](https://github.com/buildkite/agent/pull/3427), [#3424](https://github.com/buildkite/agent/pull/3424) (@dependabot[bot])

</details>

## [v6.41.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.41.0) (2025-08-29)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.10...v6.41.0)

### Changed

- Enable ECR Credential Helper, update plugins, PATH fix [#1565](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1565) (@petetomasik)
- Install AWS ECR Credential Helper [#1561](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1561) (@petetomasik)
- Upgrade gpg in AL2023 to full install [#1562](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1562) (@petetomasik)
- Implement IAM permissions required to use ECR Private Registry as pull through cache [#1560](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1560) (@petetomasik)
- AWS CLI v2 in Windows AMI [#1558](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1558) (@petetomasik)
- Ensure all AMIs are public in new split build process [#1557](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1557) (@petetomasik)
- Allow up to 5 tags to be defined on the EC2 instance role [#1556](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1556) (@petetomasik)
- Implement CloudWatch LogGroup retention policies [#1555](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1555) (@petetomasik)
- Split AMI build process [#1548](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1548) (@scadu)
- Add support for ArtifactsBucket region, with bucket ACL and Region configs [#1554](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1554) (@JoeColeman95)
- Add OnDemandBaseCapacity parameter [#1552](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1552) (@petetomasik)
- Implement new agent disconnect-after-uptime config [#1553](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1553) (@petetomasik)
- Make custom AMI builds have private visibility, by default [#1551](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1551) (@petetomasik)
- Bumping S3 Secrets plugin to v2.5.0 [#1549](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1549) (@JoeColeman95)
- ensure the SED var is used by inline commands [#1356](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1356) (@wolfeidau)
- Create additional dependencies for VPC creation completion [#1546](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1546) (@petetomasik)
- Ensure AWS_ECR_LOGIN is passed into ECR plugin [#1547](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1547) (@petetomasik)
- Clarify AgentsPerInstance behavior [#1545](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1545) (@scadu)
- chore(deps): bump golang.org/x/sys from 0.34.0 to 0.35.0 [#1543](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1543) (@dependabot[bot])
- Update changelog to v6.40.10 [#1544](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1544) (@scadu)

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.103.1](https://github.com/buildkite/agent/tree/v3.103.1) (2025-08-07)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.103.0...v3.103.1)

### Fixed

- PS-980: fix custom TMPDIR break hook wrapper [#3416](https://github.com/buildkite/agent/pull/3416) (@zhming0)

### Changed

- PS-1000: ensure a static & short checkout path for k8s stack agent [#3420](https://github.com/buildkite/agent/pull/3420) (@zhming0)
- Make the 'Pipeline upload not yet applied: processing' message info, not warning [#3419](https://github.com/buildkite/agent/pull/3419) (@moskyb)

### Internal

- build(deps): bump thor from 0.19.4 to 1.4.0 [#3417](https://github.com/buildkite/agent/pull/3417) (@dependabot[bot])
- build(deps): bump the cloud-providers group across 1 directory with 7 updates [#3414](https://github.com/buildkite/agent/pull/3414) (@dependabot[bot])
- build(deps): bump the container-images group across 7 directories with 4 updates [#3415](https://github.com/buildkite/agent/pull/3415) (@dependabot[bot])
- Update to use OIDC session tags on AWS role assumption [#3412](https://github.com/buildkite/agent/pull/3412) (@duckalini)
- chore: move the tool.go to new tool dependency [#3409](https://github.com/buildkite/agent/pull/3409) (@wolfeidau)
- Upgrade to go-pipeline v0.15.0 [#3408](https://github.com/buildkite/agent/pull/3408) (@DrJosh9000)
- Only run tests if code has changed [#3407](https://github.com/buildkite/agent/pull/3407) (@DrJosh9000)

</details>

## [v6.40.10](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.9...v6.40.10) (2025-08-13)

### Changed

- feat: gracefully terminate agents when ASG is updated with replacement [#1476](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1476) ([n-tucker](https://github.com/n-tucker))
- Allow Docker default address pools to be changed [#1542](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1542) ([petetomasik](https://github.com/petetomasik))
- Add scale-in/out cooldown params [#1540](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1540) ([scadu](https://github.com/scadu))
- Require agent-scaler 1.9.5 or newer [#1533](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1533) ([scadu](https://github.com/scadu))

### Internal

- Update buildkite-agent to v3.103.1 [#1541](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1541) ([renovate[bot]](https://github.com/apps/renovate))
- SUP-4081 - Update config.json.example for installing Elastic CI stack with the AWS CLI [#1493](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1493) ([Mykematt](https://github.com/Mykematt))
- Update dependency node to v22 [#1539](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1539) ([renovate[bot]](https://github.com/apps/renovate))
- Update buildkite plugin docker-compose to v5.10.0 [#1538](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1538) ([renovate[bot]](https://github.com/apps/renovate))
- Update ruby Docker tag to v3.4 [#1537](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1537) ([renovate[bot]](https://github.com/apps/renovate))
- Update dependency go to v1.24.5 [#1536](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1536) ([renovate[bot]](https://github.com/apps/renovate))

### Fixed

- Fix agent's signal-grace-period-seconds [#1534](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1534) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.103.1](https://github.com/buildkite/agent/tree/v3.103.1) (2025-08-07)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.103.0...v3.103.1)

### Fixed

- PS-980: fix custom TMPDIR break hook wrapper [#3416](https://github.com/buildkite/agent/pull/3416) (@zhming0)

### Changed

- PS-1000: ensure a static & short checkout path for k8s stack agent [#3420](https://github.com/buildkite/agent/pull/3420) (@zhming0)
- Make the 'Pipeline upload not yet applied: processing' message info, not warning [#3419](https://github.com/buildkite/agent/pull/3419) (@moskyb)

### Internal

- build(deps): bump thor from 0.19.4 to 1.4.0 [#3417](https://github.com/buildkite/agent/pull/3417) (@dependabot[bot])
- build(deps): bump the cloud-providers group across 1 directory with 7 updates [#3414](https://github.com/buildkite/agent/pull/3414) (@dependabot[bot])
- build(deps): bump the container-images group across 7 directories with 4 updates [#3415](https://github.com/buildkite/agent/pull/3415) (@dependabot[bot])
- Update to use OIDC session tags on AWS role assumption [#3412](https://github.com/buildkite/agent/pull/3412) (@duckalini)
- chore: move the tool.go to new tool dependency [#3409](https://github.com/buildkite/agent/pull/3409) (@wolfeidau)
- Upgrade to go-pipeline v0.15.0 [#3408](https://github.com/buildkite/agent/pull/3408) (@DrJosh9000)
- Only run tests if code has changed [#3407](https://github.com/buildkite/agent/pull/3407) (@DrJosh9000)

</details>

## [v6.40.9](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.8...v6.40.9) (2025-07-23)

### Changed

- Update docker compose to 2.38.2 and docker buildx to 0.26.1 [#1531](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1531) ([scadu](https://github.com/scadu))

### Internal

- Update to use OIDC session tokens on AWS role assumption [#1526](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1526) ([duckalini](https://github.com/duckalini))

## [v6.40.8](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.7...v6.40.8) (2025-07-22)

### Changed

- Update buildkite-agent to v3.103.0 [#1528](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1528) ([renovate[bot]](https://github.com/apps/renovate))

### Internal

- Add script for generating changelog [#1516](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1516) ([scadu](https://github.com/scadu))
- Fix Renovate placeholders references [#1525](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1525) ([scadu](https://github.com/scadu))

### Dependencies

- chore(deps): bump golang.org/x/sys from 0.33.0 to 0.34.0 [#1523](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1523) ([dependabot[bot]](https://github.com/apps/dependabot))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.103.0](https://github.com/buildkite/agent/tree/v3.103.0) (2025-07-22)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.102.2...v3.103.0)

### Added

- Configurable kubernetes-bootstrap connection timeout [#3398](https://github.com/buildkite/agent/pull/3398) (@zhming0)

### Changed

- Exit with a specific code when the Job being Acquired is Locked [#3403](https://github.com/buildkite/agent/pull/3403) (@CerealBoy)
- Rename local -> repository hooks, global -> agent hooks [#3401](https://github.com/buildkite/agent/pull/3401) (@moskyb)
- Use `BUILDKITE_PIPELINE_DEFAULT_BRANCH` as a default git diff base [#3396](https://github.com/buildkite/agent/pull/3396) (@DrJosh9000)
- `apply-if-changed` now enabled by default - `if_changed` improvements [#3387](https://github.com/buildkite/agent/pull/3387) (@DrJosh9000)

### Internal

- Update to use OIDC session tokens on AWS role assumption [#3395](https://github.com/buildkite/agent/pull/3395) (@duckalini)
- Annotate with lint findings [#3404](https://github.com/buildkite/agent/pull/3404) (@DrJosh9000)
- Lint fixes [#3383](https://github.com/buildkite/agent/pull/3383), [#3399](https://github.com/buildkite/agent/pull/3399) (@DrJosh9000)

### Dependencies

- build(deps): bump the cloud-providers group with 5 updates [#3406](https://github.com/buildkite/agent/pull/3406) (@dependabot[bot])
- build(deps): bump the container-images group across 6 directories with 2 updates [#3405](https://github.com/buildkite/agent/pull/3405) (@dependabot[bot])
- build(deps): bump the golang-x group with 4 updates [#3391](https://github.com/buildkite/agent/pull/3391) (@dependabot[bot])
- build(deps): bump google.golang.org/api from 0.240.0 to 0.241.0 in the cloud-providers group [#3389](https://github.com/buildkite/agent/pull/3389) (@dependabot[bot])
- build(deps): bump the container-images group across 6 directories with 3 updates [#3390](https://github.com/buildkite/agent/pull/3390) (@dependabot[bot])
- build(deps): bump gopkg.in/DataDog/dd-trace-go.v1 from 1.74.2 to 1.74.3 [#3388](https://github.com/buildkite/agent/pull/3388) (@dependabot[bot])

</details>

## [v6.40.7](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.6...v6.40.7) (2025-07-11)

### Changed

- Update buildkite-agent to v3.102.0 [#1511](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1511) ([renovate[bot]](https://github.com/apps/renovate))

### Added

- Add support for InstanceBuffer [#1431](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1431) ([blackliner](https://github.com/blackliner))

### Internal

- Update buildkite plugin docker-compose to v2.6.0 [#1505](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1505) ([renovate[bot]](https://github.com/apps/renovate))
- Update golang docker tag to v1.24 [#1506](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1506) ([renovate[bot]](https://github.com/apps/renovate))
- Update buildkite plugin aws-assume-role-with-web-identity to v1.4.0 [#1503](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1503) ([renovate[bot]](https://github.com/apps/renovate))
- Update dependency go to v1.24.4 [#1502](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1502) ([renovate[bot]](https://github.com/apps/renovate))
- Migrate renovate config [#1508](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1508) ([renovate[bot]](https://github.com/apps/renovate))
- Enforces IMDSv2 support on the running instance being provisioned by Packer [#1458](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1458) ([liangfu](https://github.com/liangfu))
- Renovate: add config for buildkite-agent [#1507](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1507) ([scadu](https://github.com/scadu))
- Configure Renovate [#1501](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1501) ([renovate[bot]](https://github.com/apps/renovate))

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.102.0](https://github.com/buildkite/agent/tree/v3.102.0) (2025-07-09)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.101.0...v3.102.0)

### Added

- Add disconnect-after-uptime flag to set a max lifetime for agents [#3370](https://github.com/buildkite/agent/pull/3370) (@nosammai)

### Changed

- Exit with same code in acquire-job mode [#3376](https://github.com/buildkite/agent/pull/3376) (@DrJosh9000)

### Fixed

- Fix git mirrors + refspec [#3381](https://github.com/buildkite/agent/pull/3381) (@sj26)
- Print valid JSON in log output [#3374](https://github.com/buildkite/agent/pull/3374) (@ChrisBr)
- Adding a reference in our docs the limit of an annotation's contexts [#3261](https://github.com/buildkite/agent/pull/3261) (@lizrabuya)
- docs redactor clarify multi-secret JSON usage and limit [#3343](https://github.com/buildkite/agent/pull/3343) (@ivannalisetska)

### Internal

- Update homebrew formula location [#3375](https://github.com/buildkite/agent/pull/3375) (@sj26)

### Dependencies

- build(deps): bump the container-images group across 6 directories with 2 updates [#3379](https://github.com/buildkite/agent/pull/3379) (@dependabot[bot])
- build(deps): bump google.golang.org/api from 0.239.0 to 0.240.0 in the cloud-providers group [#3377](https://github.com/buildkite/agent/pull/3377) (@dependabot[bot])
- build(deps): bump the container-images group across 7 directories with 3 updates [#3378](https://github.com/buildkite/agent/pull/3378) (@dependabot[bot])

</details>

## [v6.40.6](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.5...v6.40.6) (2025-07-03)

### Changed

- Update agent to v3.101.0 [#1499](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1499) ([scadu](https://github.com/scadu))

<details>
  <summary><h3>Agent Changelog</h3></summary>
## [v3.101.0](https://github.com/buildkite/agent/tree/v3.101.0) (2025-07-01)
[Full Changelog](https://github.com/buildkite/agent/compare/v3.100.1...v3.101.0)

### Added

- Add support for http/protobuf transport for OTLP [#3366](https://github.com/buildkite/agent/pull/3366) (@catkins)

### Fixed

- Tweak apply-if-changed flag and usage string [#3367](https://github.com/buildkite/agent/pull/3367) (@DrJosh9000)
- Gather changed files list once [#3368](https://github.com/buildkite/agent/pull/3368) (@DrJosh9000)
- if_changed fixes: support older Git versions, adhere to skip string limit [#3372](https://github.com/buildkite/agent/pull/3372) (@DrJosh9000)
- Self-execute the path from os.Executable in more places [#3338](https://github.com/buildkite/agent/pull/3338) (@DrJosh9000)

### Dependencies

- build(deps): bump the otel group with 9 updates [#3362](https://github.com/buildkite/agent/pull/3362) (@dependabot[bot])
- build(deps): bump the cloud-providers group with 2 updates [#3363](https://github.com/buildkite/agent/pull/3363) (@dependabot[bot])
- build(deps): bump the container-images group across 6 directories with 2 updates [#3364](https://github.com/buildkite/agent/pull/3364) (@dependabot[bot])
- build(deps): bump gopkg.in/DataDog/dd-trace-go.v1 from 1.74.0 to 1.74.2 [#3365](https://github.com/buildkite/agent/pull/3365) (@dependabot[bot])
- build(deps): bump github.com/go-viper/mapstructure/v2 from 2.2.1 to 2.3.0 [#3371](https://github.com/buildkite/agent/pull/3371) (@dependabot[bot])

</details>

## [v6.40.5](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.4...v6.40.5) (2025-07-02)

### Added

- Allow terminating EC2 when no enough disk space available [#1494](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1494) ([scadu](https://github.com/scadu))

### Internal

- Add new parameters to labeled sections [#1497](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1497) ([scadu](https://github.com/scadu))

## [v6.40.4](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.40.4) (2025-06-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.3...v6.40.4)

### Changed

- Update agent v3.98.1 to v3.100.1 [#1495](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1495) (@catkins)

<details>
  <summary><h3>Agent Changelog</h3></summary>

## [v3.100.1](https://github.com/buildkite/agent/tree/v3.100.1) (2025-06-25)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.100.0...v3.100.1)

### Fixed

- Fix regression in pipeline upload with no-interpolation [#3359](https://github.com/buildkite/agent/pull/3359) (@DrJosh9000)

### Internal

- Avoid goroutine failing after test [#3356](https://github.com/buildkite/agent/pull/3356) (@DrJosh9000)

### Dependencies

- build(deps): bump github.com/buildkite/shellwords from 0.0.0-20180315084142-c3f497d1e000 to 1.0.0 [#3352](https://github.com/buildkite/agent/pull/3352) (@dependabot[bot])
- build(deps): bump github.com/go-chi/chi/v5 from 5.2.1 to 5.2.2 [#3353](https://github.com/buildkite/agent/pull/3353) (@dependabot[bot])
- build(deps): bump the container-images group across 6 directories with 2 updates [#3354](https://github.com/buildkite/agent/pull/3354) (@dependabot[bot])
- build(deps): bump the cloud-providers group with 5 updates [#3355](https://github.com/buildkite/agent/pull/3355) (@dependabot[bot])

## [v3.100.0](https://github.com/buildkite/agent/tree/v3.100.0) (2025-06-23)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.99.0...v3.100.0)

### Fixed

- PS-794: fix vendored plugin path ending with slash breaking envvar names [#3346](https://github.com/buildkite/agent/pull/3346) (@zhming0)

### Added

- [PIPE-1021] Propagate parent OTel trace/span from backend if provided [#3348](https://github.com/buildkite/agent/pull/3348) (@catkins)

## [v3.99.0](https://github.com/buildkite/agent/tree/v3.99.0) (2025-06-20)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.98.2...v3.99.0)

### Fixed

- Fix AquireJob to return early and trigger a sentinal error for rejection [#3349](https://github.com/buildkite/agent/pull/3349) (@wolfeidau)
- Upload all pipelines present in the input [#3347](https://github.com/buildkite/agent/pull/3347) (@DrJosh9000)
- Add if_changed processing to pipeline upload [#3226](https://github.com/buildkite/agent/pull/3226) (@DrJosh9000)

> [!IMPORTANT]
> This includes a fix for a regression agent behavior, AcquireJob which no longer reports "non eligible" jobs with a exit code 27.

## [v3.98.2](https://github.com/buildkite/agent/tree/v3.98.2) (2025-06-17)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.98.1...v3.98.2)

### Fixed

- Fix PR ref retry logic [#3339](https://github.com/buildkite/agent/pull/3339) (@moskyb)
- Add stack_error signal reason [#3332](https://github.com/buildkite/agent/pull/3332) (@moskyb)
- Better helptext [#3334](https://github.com/buildkite/agent/pull/3334) (@moskyb)
- Update CLI cancel_signal arg description [#3325](https://github.com/buildkite/agent/pull/3325) (@petetomasik)

### Internal

- Dependency updates [#3342](https://github.com/buildkite/agent/pull/3342) [#3341](https://github.com/buildkite/agent/pull/3341) [#3340](https://github.com/buildkite/agent/pull/3340) [#3336](https://github.com/buildkite/agent/pull/3336) [#3337](https://github.com/buildkite/agent/pull/3337) [#3335](https://github.com/buildkite/agent/pull/3335) (@dependabot[bot])

</details>

## [v6.40.3](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.2...v6.40.3) (2025-06-25)

### Added

- feat: pave road to resource limit control [#1481](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1481) ([scadu](https://github.com/scadu))

### Internal

- chore: add cfn-lint to the pipeline [#1491](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1491) ([scadu](https://github.com/scadu))
- Add link from build badge in README [#1490](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1490) ([sj26](https://github.com/sj26))
- Update EC2 README after AWS section change in Docs [#1489](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1489) ([karensawrey](https://github.com/karensawrey))

## [v6.40.2](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.1...v6.40.2) (2025-06-11)

- fix: update agent-scaler to 1.9.4 [#1487](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1487) ([scadu](https://github.com/scadu))

## [v6.40.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.40.0...v6.40.1) (2025-06-10)

- fix: correct reference to Elastic CI Mode toggle [#1485](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1485) ([scadu](https://github.com/scadu))

## [v6.40.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.39.0...v6.40.0) (2025-06-10)

- feat: add graceful scale-in with experimental Elastic CI Mode [#1475](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1475) ([scadu](https://github.com/scadu))

## [v6.39.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.39.0) (2025-06-06)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.38.0...v6.39.0)

### Changed

- Bump Agent v3.97.0 -> v3.98.1 [#1482](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1482) (@jeremybumsted)
- Update to latest aws lambda runtime [#1462](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1462) (@lswith)

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.98.1](https://github.com/buildkite/agent/tree/v3.98.1) (2025-06-04)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.98.0...v3.98.1)

### Fixed

- Gracefully Handle Missing GitHub PR refs/pull/%s/head in Checkout [#3294](https://github.com/buildkite/agent/pull/3294) (@123sarahj123)
- Fix bootstrap subprocess handling [#3331](https://github.com/buildkite/agent/pull/3331) (@DrJosh9000)
- Reduce git fetch from twice to once for typical Github PR build [#3327](https://github.com/buildkite/agent/pull/3327) (@zhming0)
- Set job log tempfile permissions to 644 (was 600) [#3330](https://github.com/buildkite/agent/pull/3330) (@moskyb)

### Internal

- Tag tests with os / arch [#3326](https://github.com/buildkite/agent/pull/3326) (@catkins)

## [v3.98.0](https://github.com/buildkite/agent/tree/v3.98.0) (2025-05-27)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.97.2...v3.98.0)

### Added

- Add build URL to log fields [#3317](https://github.com/buildkite/agent/pull/3317) (@ChrisBr)
- Add kubernetes-bootstrap subcommand [#3306](https://github.com/buildkite/agent/pull/3306), [#3314](https://github.com/buildkite/agent/pull/3314), [#3316](https://github.com/buildkite/agent/pull/3316) (@DrJosh9000)

### Fixed

- Fix `redactor add --format json` help string [#3322](https://github.com/buildkite/agent/pull/3322) (@francoiscampbell)

## Dependency updates

- [#3320](https://github.com/buildkite/agent/pull/3320), [#3318](https://github.com/buildkite/agent/pull/3318), [#3319](https://github.com/buildkite/agent/pull/3319), [#3323](https://github.com/buildkite/agent/pull/3323), [#3321](https://github.com/buildkite/agent/pull/3321) (@dependabot[bot])

## [v3.97.2](https://github.com/buildkite/agent/tree/v3.97.2) (2025-05-13)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.97.1...v3.97.2)

### Fixed

- fix: Don't disconnect-after-idle when just given a job [#3312](https://github.com/buildkite/agent/pull/3312) (@DrJosh9000)

### Dependency updates

- [#3307](https://github.com/buildkite/agent/pull/3307), [#3311](https://github.com/buildkite/agent/pull/3311), [#3308](https://github.com/buildkite/agent/pull/3308), [#3309](https://github.com/buildkite/agent/pull/3309), [#3310](https://github.com/buildkite/agent/pull/3310) (@dependabot[bot])

## [v3.97.1](https://github.com/buildkite/agent/tree/v3.97.1) (2025-05-12)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.97.0...v3.97.1)

### Fixed

- Fix unusable `BUILDKITE_AGENT_TAGS_FROM_EC2_TAGS` env var [#3285](https://github.com/buildkite/agent/pull/3285) (@shanesmith)
- Set ignore_agent_in_dispatches when finishing with disconnect-after-job [#3297](https://github.com/buildkite/agent/pull/3297) (@DrJosh9000)

### Internal

- Introduce a structure where coverage can increase on githttp checkout code [#3296](https://github.com/buildkite/agent/pull/3296) (@wolfeidau)
- TE-3708-follow-up: Use go test -cover to generate coverage report [#3295](https://github.com/buildkite/agent/pull/3295) (@zhming0)
- TE-3708: use bktec on agent [#3292](https://github.com/buildkite/agent/pull/3292) (@zhming0)

### Dependency updates

- [#3298](https://github.com/buildkite/agent/pull/3298), [#3300](https://github.com/buildkite/agent/pull/3300), [#3301](https://github.com/buildkite/agent/pull/3301), [#3299](https://github.com/buildkite/agent/pull/3299), [#3287](https://github.com/buildkite/agent/pull/3287), [#3290](https://github.com/buildkite/agent/pull/3290), [#3291](https://github.com/buildkite/agent/pull/3291) (@dependabot[bot])

</details>

## [v6.38.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.37.0...v6.38.0) (2025-05-13)

## Changed

- Bump Docker buildx to v0.23.0 and Docker Compose to v2.35.1 by @orien in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1472>
- ⬆️ Bump Windows server to 2022 by @mcncl and @scadu in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1456>
- Bump golang.org/x/sys from 0.32.0 to 0.33.0 by @dependabot in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1478>

## [v6.37.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.36.0...v6.37.0) (2025-04-30)

### Added

- Option to recursively copy AWS SSM parameters to an env file by @wolfeidau in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1455>
- More instance types by @ivannalisetska in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1465>
- `BuildkiteAgentSignalGracePeriod` parameter by @mcncl in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1468>

### Changed

- Buildkite Agent v3.97.0, was v3.93.1 by @pda & @PriyaSudip in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1473> & <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1453>
- Go 1.23 by @mcncl in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1467>
  - Go 1.23.6 (just fixes) by @mcncl in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1469>
- Bump golang.org/x/sys from 0.30.0 to 0.32.0 by @dependabot in <https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1464>

## [v6.36.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.35.0...v6.36.0) (2025-03-10)

### Changed

- Bump buildkite-agent to v3.93.1 [#1449](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1449) ([DrJosh9000](https://github.com/DrJosh9000))
- Tidy up hcl whitespace and upgrade windows to use gp3 for more iops [#1407](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1407) ([wolfeidau](https://github.com/wolfeidau))

### Fixed

- fix: make sure buildkite-agent.service is not terminated by OOM [#1450](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1450) ([scadu](https://github.com/scadu))

### Internal

- Update CODEOWNERS [#1447](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1447) ([karensawrey](https://github.com/karensawrey))

### Dependencies

- Bump github.com/google/go-cmp from 0.6.0 to 0.7.0 [#1448](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1448) ([dependabot[bot]](https://github.com/apps/dependabot))

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.93.1](https://github.com/buildkite/agent/tree/v3.93.1) (2025-02-27)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.93.0...v3.93.1)

### Added

- Set env when job cancelled for hooks [#3213](https://github.com/buildkite/agent/pull/3213) (@sj26)

## [v3.93.0](https://github.com/buildkite/agent/tree/v3.93.0) (2025-02-26)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.92.1...v3.93.0)

### Added

- Handle pause actions [#3211](https://github.com/buildkite/agent/pull/3211) (@DrJosh9000)
- Add agent stop command [#3198](https://github.com/buildkite/agent/pull/3198) (@sj26)

### Changed

- Skip pushing the git commit metadata if BUILDKITE_COMMIT_RESOLVED=true [#3152](https://github.com/buildkite/agent/pull/3152) (@CerealBoy)
- Update cancel_signal.go [#3197](https://github.com/buildkite/agent/pull/3197) (@karensawrey)
- Capture datadog metrics usage from registering agents [#3195](https://github.com/buildkite/agent/pull/3195) (@wolfeidau)
- Capture some HTTP client details from registering agents [#3193](https://github.com/buildkite/agent/pull/3193) (@yob)

### Fixed

- Change the signal handler to ensure the agent quits after the grace period [#3200](https://github.com/buildkite/agent/pull/3200) (@wolfeidau)
- Don't fail if the interrupt fails when the PID is already exited [#3199](https://github.com/buildkite/agent/pull/3199) (@wolfeidau)
- bash shouldn't be assumed to be in /bin for portability [#1534](https://github.com/buildkite/agent/pull/1534) (@jgedarovich)

### Internal

- Fixes from the new modernize analyzer from the Go team [#3209](https://github.com/buildkite/agent/pull/3209) (@wolfeidau)
- Kill exp/maps and replace with stdlib maps [#3210](https://github.com/buildkite/agent/pull/3210) (@moskyb)

### Dependabot

- Dependencies - they just keep being updated! [#3203](https://github.com/buildkite/agent/pull/3203), [#3208](https://github.com/buildkite/agent/pull/3208), [#3205](https://github.com/buildkite/agent/pull/3205), [#3204](https://github.com/buildkite/agent/pull/3204), [#3207](https://github.com/buildkite/agent/pull/3207), [#3183](https://github.com/buildkite/agent/pull/3183), [#3186](https://github.com/buildkite/agent/pull/3186), [#3194](https://github.com/buildkite/agent/pull/3194) (@dependabot[bot])

## [v3.92.1](https://github.com/buildkite/agent/tree/v3.92.1) (2025-02-13)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.92.0...v3.92.1)

### Removed

- Revert "Ensure the log streamer respects forced shutdown of the agent" [#3191](https://github.com/buildkite/agent/pull/3191) (@wolfeidau)
- Revert "Fix data race on exitImmediately" [#3190](https://github.com/buildkite/agent/pull/3190) (@wolfeidau)

### Dependabot

- The usual updates: [#3188](https://github.com/buildkite/agent/pull/3188), [#3185](https://github.com/buildkite/agent/pull/3185) (@dependabot[bot])

> [!NOTE]
> Reverted [#3180](https://github.com/buildkite/agent/pull/3180) and [#3187](https://github.com/buildkite/agent/pull/3187) as this change introduced a bug which resulted in truncated log output. Will re-think this fix and push it out again in another release after we do some more testing.

## [v3.92.0](https://github.com/buildkite/agent/tree/v3.92.0) (2025-02-12)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.91.0...v3.92.0)

### Fixed

- Ensure the log streamer respects forced shutdown of the agent [#3180](https://github.com/buildkite/agent/pull/3180) (@wolfeidau)
- Fix data race on exitImmediately [#3187](https://github.com/buildkite/agent/pull/3187) (@DrJosh9000)
- Reduce timeout for these two operations to avoid holding up compute [#3177](https://github.com/buildkite/agent/pull/3177) (@wolfeidau)
- Timeout waiting for client containers [#3172](https://github.com/buildkite/agent/pull/3172) (@DrJosh9000)
- Clean up worker pool implementation [#3171](https://github.com/buildkite/agent/pull/3171) (@DrJosh9000)

### Internal

- rm bazel-\*, add to .gitignore [#3178](https://github.com/buildkite/agent/pull/3178) (@DrJosh9000)
- Speed up needlessly slow tests [#3179](https://github.com/buildkite/agent/pull/3179) (@DrJosh9000)

### Dependabot

- The usual updates: [#3184](https://github.com/buildkite/agent/pull/3184), [#3182](https://github.com/buildkite/agent/pull/3182), [#3174](https://github.com/buildkite/agent/pull/3174), [#3173](https://github.com/buildkite/agent/pull/3173), [#3176](https://github.com/buildkite/agent/pull/3176) (@dependabot[bot])

</details>

## [v6.35.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.34.0...v6.35.0) (2025-02-06)

### Added

- Let user provide full KMS Key ARN and update descriptions [#1425](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1425) ([toothbrush](https://github.com/toothbrush))
- Additional permissions are required when upgrading the scaler version [#1440](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1440) ([wolfeidau](https://github.com/wolfeidau))

### Internal

- Bump golang.org/x/sys from 0.29.0 to 0.30.0 [#1446](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1446) ([dependabot[bot]](https://github.com/apps/dependabot))
- bump agent version to v3.91.0 [#1443](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1443) ([jeremybumsted](https://github.com/jeremybumsted))
- Create CODEOWNERS [#1442](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1442) ([karensawrey](https://github.com/karensawrey))

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.91.0](https://github.com/buildkite/agent/tree/v3.91.0) (2025-01-28)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.90.0...v3.91.0)

### Changed

- Jitter within ping, status, log loops [#3164](https://github.com/buildkite/agent/pull/3164) (@DrJosh9000)

### Fixed

- Roko v1.3.1 [#3157](https://github.com/buildkite/agent/pull/3157) (@moskyb)
- Better plugin checkout logging [#3166](https://github.com/buildkite/agent/pull/3166) (@DrJosh9000)

### Internal

- Add /.buildkite dir for Dockerfile updates [#3162](https://github.com/buildkite/agent/pull/3162) (@DrJosh9000)

</details>

## [v6.34.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.34.0) (2025-01-21)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.33.0...v6.34.0)

### Changed

- Upgrade the agent scaler which introduces a new agent endpoint param [#1437](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1437) (@wolfeidau)
- ➖ Docker can be a range of GIDs [#1436](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1436) (@mcncl)
- Ec2 instance connect [#1432](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1432) (@blackliner)

### Fixed

- Fix PATH used by jobs [#1420](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1420) (@jonhiggs)

### Internal

- 🔨 Add GitHub action for Linear sync [#1433](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1433) (@mcncl)
- Add EBS volume tag for BK queue, keep optional cost allocation tags [#1430](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1430) (@petetomasik)

> [!WARNING]
> This release will force an upgrade of the agent scaler by checking the version is 1.9.1 or higher. This is required so we can introduce a new parameter to the agent scaler to pass through agent endpoint.

## [v6.33.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.33.0) (2025-01-09)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.32.0...v6.33.0)

### Added

- This adds an optional override for agent API endpoint [#1428](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1428) (@wolfeidau)

### Internal

- Bump agent to v3.89.0 [#1427](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1427) (@CerealBoy)
- Bump golang.org/x/sys from 0.28.0 to 0.29.0 [#1426](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1426) (@dependabot[bot])

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.89.0](https://github.com/buildkite/agent/tree/v3.89.0) (2025-01-06)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.88.0...v3.89.0)

### Added

- Adding support for Additional Hooks Paths [#3124](https://github.com/buildkite/agent/pull/3124) (@CerealBoy)

### Internal

- Bump the container-images group across 5 directories with 2 updates [#3143](https://github.com/buildkite/agent/pull/3143) (@dependabot[bot])
- Update golang.org/x/net [#3140](https://github.com/buildkite/agent/pull/3140) (@yob)

</details>

## [v6.32.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.32.0) (2024-12-19)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.31.0...v6.32.0)

### Changed

- Bump agent to v3.88.0 [#1418](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1418) (@DrJosh9000)

### Release process changes

- Increase AMI garbage collection to 100 images per run [#1417](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1417) (@yob)
- remove DRY_RUN flag from AMI cleaning script [#1416](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1416) (@yob)
- Expand the AMI cleaning pipeline to all regions [#1415](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1415) (@yob)
- New pipeline: deregister old AMIs [#1414](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1414) (@yob)
- Assume an IAM role via OIDC when running integration tests [#1413](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1413) (@yob)
- stop setting ACLs when publishing templates to S3 [#1412](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1412) (@yob)
- Update bk/elastic-ci-stack-s3-secrets-hooks to v2.2.0 [#1411](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1411) (@yob)
- Try harder to delete test S3 logging buckets created during CI [#1410](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1410) (@yob)

### Dependency bumps

- Bump golang.org/x/sys from 0.27.0 to 0.28.0 [#1409](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1409) (@dependabot[bot])

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.88.0](https://github.com/buildkite/agent/tree/v3.88.0) (2024-12-18)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.87.1...v3.88.0)

### Changed

- Prefix fatal error message with 'buildkite-agent:' [#3135](https://github.com/buildkite/agent/pull/3135) (@jordandcarter)
- Notify when host and bootstrap agent paths mismatch [#3123](https://github.com/buildkite/agent/pull/3123) (@jordandcarter)

### Fixed

- Enable process debug logging [#3134](https://github.com/buildkite/agent/pull/3134) (@patrobinson)
- Ignore empty submodule clone configs [#3122](https://github.com/buildkite/agent/pull/3122) (@DrJosh9000)
- fix: allow for empty files on hook check [#3117](https://github.com/buildkite/agent/pull/3117) (@nzspambot)
- Parse more standalone `$` cases as literal `$`s and not variable expansions:
  - Bump github.com/buildkite/go-pipeline from 0.13.2 to 0.13.3 [#3137](https://github.com/buildkite/agent/pull/3137) (@dependabot[bot])
  - Bump github.com/buildkite/interpolate from 0.1.4 to 0.1.5 [#3138](https://github.com/buildkite/agent/pull/3138) (@dependabot[bot])

### Dependabot

- [#3136](https://github.com/buildkite/agent/pull/3136), [#3127](https://github.com/buildkite/agent/pull/3127), [#3129](https://github.com/buildkite/agent/pull/3129), [#3128](https://github.com/buildkite/agent/pull/3128), [#3130](https://github.com/buildkite/agent/pull/3130), [#3132](https://github.com/buildkite/agent/pull/3132), [#3131](https://github.com/buildkite/agent/pull/3131), [#3133](https://github.com/buildkite/agent/pull/3133), [#3125](https://github.com/buildkite/agent/pull/3125), [#3119](https://github.com/buildkite/agent/pull/3119), [#3120](https://github.com/buildkite/agent/pull/3120), [#3121](https://github.com/buildkite/agent/pull/3121), [#3116](https://github.com/buildkite/agent/pull/3116), [#3115](https://github.com/buildkite/agent/pull/3115) (@dependabot[bot])

</details>

## [v6.31.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.31.0) (2024-12-09)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.30.0...v6.31.0)

### Changed

- Bump agent to 3.87.1 [#1404](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1404) (@wolfeidau)
- Bump Docker buildx to v0.18.0 and Docker Compose to v2.30.3 [#1401](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1401) (@orien)
- Bump Docker buildx to v0.19.2 and Docker Compose to v2.31.0 [#1406](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1406) (@orien)

### Fixed

- Update packer and the AMI with some fixes for binfmt [#1405](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1405) (@wolfeidau)

### Internal

- PS-195 increase the instance_types from 4 to 10 [#1396](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1396) (@SorchaAbel)
- Various dependency bumps: [#1397](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1397) (@dependabot[bot])

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.87.1](https://github.com/buildkite/agent/tree/v3.87.1) (2024-11-26)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.87.0...v3.87.1)

### Fixed

- Fix duplicated output when debug is enabled [#3108](https://github.com/buildkite/agent/pull/3108) (@DrJosh9000)

### Changed

- Small change to annotation example [#3106](https://github.com/buildkite/agent/pull/3106) (@PriyaSudip)

### Internal

- Use Ubuntu codename labels to refer to base images [#3103](https://github.com/buildkite/agent/pull/3103) (@DrJosh9000)

### Dependabot

- The usual updates: [#3111](https://github.com/buildkite/agent/pull/3111), [#3112](https://github.com/buildkite/agent/pull/3112), [#3110](https://github.com/buildkite/agent/pull/3110), [#3109](https://github.com/buildkite/agent/pull/3109), [#3113](https://github.com/buildkite/agent/pull/3113), [#3104](https://github.com/buildkite/agent/pull/3104), [#3098](https://github.com/buildkite/agent/pull/3098), [#3102](https://github.com/buildkite/agent/pull/3102), [#3097](https://github.com/buildkite/agent/pull/3097), [#3101](https://github.com/buildkite/agent/pull/3101) (@dependabot[bot])

## [v3.87.0](https://github.com/buildkite/agent/tree/v3.87.0) (2024-11-18)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.86.0...v3.87.0)

### Changed

- Remove signal reason unable_to_verify_signature and replace with signature_rejected [#3094](https://github.com/buildkite/agent/pull/3094) (@jordandcarter)

### Fixed

- Don't surface expected stderr output from git rev-parse [#3095](https://github.com/buildkite/agent/pull/3095) (@CerealBoy)
- Add retry around NewS3Client [#3092](https://github.com/buildkite/agent/pull/3092) (@l-suzuki)

### Internal

- Soft fail upload of packages docker images [#3093](https://github.com/buildkite/agent/pull/3093) (@tommeier)
- Switch to agent-base images [#3091](https://github.com/buildkite/agent/pull/3091) (@DrJosh9000)

## [v3.86.0](https://github.com/buildkite/agent/tree/v3.86.0) (2024-11-12)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.85.1...v3.86.0)

### Added

- Add `force-grace-period-seconds` argument to `step cancel` command [#3084](https://github.com/buildkite/agent/pull/3084) (@mitchbne)

### Changed

- Rename env var to `BUILDKITE_STEP_CANCEL_FORCE_GRACE_PERIOD_SECONDS` [#3087](https://github.com/buildkite/agent/pull/3087) (@mitchbne)
- Drop Ubuntu 18.04, add Ubuntu 24.04 [#3078](https://github.com/buildkite/agent/pull/3078) (@DrJosh9000)

### Fixed

- Handle older version of remote ref error message [#3082](https://github.com/buildkite/agent/pull/3082) (@steveh)

### Internal

- dependabot: Group Dockerfiles [#3077](https://github.com/buildkite/agent/pull/3077) (@DrJosh9000)
- Various dependency bumps: [#3086](https://github.com/buildkite/agent/pull/3086), [#3085](https://github.com/buildkite/agent/pull/3085), [#3081](https://github.com/buildkite/agent/pull/3081), [#3079](https://github.com/buildkite/agent/pull/3079) (@dependabot[bot])

## [v3.85.1](https://github.com/buildkite/agent/tree/v3.85.1) (2024-11-09)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.85.0...v3.85.1)

### Fixed

- Fix another nil pointer panic in k8s mode [#3075](https://github.com/buildkite/agent/pull/3075) (@DrJosh9000)
- Fix nil pointer panic in k8s mode [#3074](https://github.com/buildkite/agent/pull/3074) (@DrJosh9000)

## [v3.85.0](https://github.com/buildkite/agent/tree/v3.85.0) (2024-11-07)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.84.0...v3.85.0)

### Added

- Create `buildkite-agent step cancel` subcommand [#3070](https://github.com/buildkite/agent/pull/3070) (@mitchbne)

### Changed

- Support installing specific versions via script [#3069](https://github.com/buildkite/agent/pull/3069) (@jordandcarter)
- Promote polyglot-hooks experiment to default [#3063](https://github.com/buildkite/agent/pull/3063) (@DrJosh9000)
- Use sha256 in the checksum verification [#3062](https://github.com/buildkite/agent/pull/3062) (@esenmarti)
- Minor update to the 'redactor' CLI command examples. [#3060](https://github.com/buildkite/agent/pull/3060) (@gilesgas)

### Fixed

- Fix zzglob import path [#3057](https://github.com/buildkite/agent/pull/3057) (@DrJosh9000)

### Internal

- Shell package cleanup [#3068](https://github.com/buildkite/agent/pull/3068) (@DrJosh9000)
- Remove .editorconfig [#3064](https://github.com/buildkite/agent/pull/3064) (@DrJosh9000)
- Various dependency bumps: [#3066](https://github.com/buildkite/agent/pull/3066) [#3065](https://github.com/buildkite/agent/pull/3065) [#3067](https://github.com/buildkite/agent/pull/3067) (@dependabot[bot])

</details>

## [v6.30.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.30.0) (2024-10-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.29.1...v6.30.0)

### Added

- Add support for c8g instances. [#1392](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1392) (@toothbrush)
- Restore SSM Session Manager Plugin [#1389](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1389) (@ellsclytn)

### Changed

- Bump agent to v3.84.0 [#1393](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1393) (@DrJosh9000)

### Internal

- fix: update goss to be more explicit with platform in docker tests [#1390](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1390) (@wolfeidau)

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.84.0](https://github.com/buildkite/agent/tree/v3.84.0) (2024-10-28)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.83.1...v3.84.0)

### Added

- Add command for canceling a running a build [#2958](https://github.com/buildkite/agent/pull/2958) (@dannymidnight)
- Add tini-static to alpine images [#3054](https://github.com/buildkite/agent/pull/3054) (@DrJosh9000)

### Fixed

- Implement several documentation improvements to the Agent (for the Buildkite Docs). [#3043](https://github.com/buildkite/agent/pull/3043) (@gilesgas)
- Allow token to be empty if graphql-token is provided [#3051](https://github.com/buildkite/agent/pull/3051) (@jordandcarter)
- Fix multiline secret redaction when output with
  [#3050](https://github.com/buildkite/agent/pull/3050) (@DrJosh9000)
- k8s exec: Perform liveness check of clients [#3045](https://github.com/buildkite/agent/pull/3045) (@DrJosh9000)
- Fix request headers for multipart [#3042](https://github.com/buildkite/agent/pull/3042) (@DrJosh9000)

### Internal

- install.sh tidyups [#3032](https://github.com/buildkite/agent/pull/3032) (@DrJosh9000)
- Parallel container image uploads [#3035](https://github.com/buildkite/agent/pull/3035) (@DrJosh9000)
- Various dependency bumps: [#3058](https://github.com/buildkite/agent/pull/3058), [#3026](https://github.com/buildkite/agent/pull/3026), [#3055](https://github.com/buildkite/agent/pull/3055), [#3056](https://github.com/buildkite/agent/pull/3056), [#3048](https://github.com/buildkite/agent/pull/3048), [#3047](https://github.com/buildkite/agent/pull/3047), [#3049](https://github.com/buildkite/agent/pull/3049), [#3036](https://github.com/buildkite/agent/pull/3036), [#3041](https://github.com/buildkite/agent/pull/3041), [#3040](https://github.com/buildkite/agent/pull/3040), [#3037](https://github.com/buildkite/agent/pull/3037), [#3039](https://github.com/buildkite/agent/pull/3039) (@dependabot[bot])

</details>

## [v6.29.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.29.1) (2024-10-10)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.29.0...v6.29.1)

### Fixed

- Bump agent to v3.83.1 [#1385](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1385) (@DrJosh9000)

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.83.1](https://github.com/buildkite/agent/tree/v3.83.0) (2024-10-10)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.83.0...v3.83.1)

### Fixed

- Fix artifact up/download timeouts [#3033](https://github.com/buildkite/agent/pull/3033) (@DrJosh9000)

</details>

## [v6.29.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.29.0) (2024-10-09)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.28.0...v6.29.0)

### Fixed

- Add m8g instances to UsingArmInstances [#1381](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1381) (@wgrrrr)

### Changed

- Bump agent to v3.83.0 [#1383](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1383) (@DrJosh9000)
- Bump golang.org/x/sys from 0.25.0 to 0.26.0 [#1382](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1382) (@dependabot[bot])

<details>
<summary><h3>Agent Changelog</h3></summary>

## [v3.83.0](https://github.com/buildkite/agent/tree/v3.83.0) (2024-10-08)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.82.1...v3.83.0)

### Added

- Exit with code 94 if a mirror lock times out [#3023](https://github.com/buildkite/agent/pull/3023) (@DrJosh9000)
- Add support for oidc aws session tags [#3015](https://github.com/buildkite/agent/pull/3015) (@sj26)
- Support for future multipart artifact uploads [#2991](https://github.com/buildkite/agent/pull/2991) (@DrJosh9000)

### Fixed

- Tweak BUILDKITE_IGNORED_ENV handling [#3029](https://github.com/buildkite/agent/pull/3029) (@DrJosh9000)
- BUG FIX: Ensure Build Title Is Correct When Checkout Is Skipped [#3024](https://github.com/buildkite/agent/pull/3024) (@123sarahj123)
- Ensure all string slice args have whitespace cleaned off of each element [#3021](https://github.com/buildkite/agent/pull/3021) (@moskyb)
- Fix data race on worker stop [#3016](https://github.com/buildkite/agent/pull/3016) (@DrJosh9000)

### Internal

- Migrate Agent Pipeline to Agent Cluster [#3018](https://github.com/buildkite/agent/pull/3018) (@matthewborden)
- Refactor the various agent HTTP clients [#3017](https://github.com/buildkite/agent/pull/3017) (@DrJosh9000)
- Dependabot bumps to busybox [#3025](https://github.com/buildkite/agent/pull/3025), golang.org/x packages [#3027](https://github.com/buildkite/agent/pull/3027), cloud provider packages [#3028](https://github.com/buildkite/agent/pull/3028), [#3019](https://github.com/buildkite/agent/pull/3019), [#3013](https://github.com/buildkite/agent/pull/3013), [#3009](https://github.com/buildkite/agent/pull/3009), DataDog packages [#3010](https://github.com/buildkite/agent/pull/3010) Ubuntu [#3012](https://github.com/buildkite/agent/pull/3012), [#3008](https://github.com/buildkite/agent/pull/3008), and go-pipeline [#3014](https://github.com/buildkite/agent/pull/3014) (@dependabot[bot])

</details>

## [v6.28.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.28.0) (2024-09-24)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.27.0...v6.28.0)

### Fixed

- fix: Add `r8g` to the `UsingArmInstances` logic [#1373](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1373) (@ParkMyCar)
- Bump agent to v3.82.1 [#1376](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1376) (@patrobinson)

### Changed

- Pin amazon linux ami [#1377](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1377) (@patrobinson)
- Remove Test Splitter [#1372](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1372) (@nprizal)

<details>
<summary>Agent Changelog</summary>

## [v3.82.1](https://github.com/buildkite/agent/tree/v3.82.1) (2024-09-23)

### Fixed

- Work around issue with http2 connections on linux not cleanly closing, causing agents to be marked as lost [#3005](https://github.com/buildkite/agent/pull/3005) (@patrobinson)

</details>

## [v6.27.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.27.0) (2024-09-13)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.26.0...v6.27.0)

### Added

- Add signing verification behaviour and fix windows config option [#1370](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1370) (@wolfeidau)

## [v6.26.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.26.0) (2024-09-11)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.25.0...v6.26.0)

### Added

- Add the option to create a KMS key for signing of pipelines [#1366](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1366) (@wolfeidau)

### Changed

- Bump agent to v3.81.0 [#1368](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1368) (@wolfeidau)
- Bump agent to v3.80.0 [#1365](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1365) (@wolfeidau)

<details>
<summary>Agent Changelog</summary>

## [v3.81.0](https://github.com/buildkite/agent/tree/v3.81.0) (2024-09-10)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.80.0...v3.81.0)

### Fixed

- Fix for region discovery issue with aws sdkv2 when running in ec2 [#2977](https://github.com/buildkite/agent/pull/2977) (@wolfeidau)
- Explain verification-failure-behavior in more detail [#2984](https://github.com/buildkite/agent/pull/2984) (@DrJosh9000)

### Added

- Add sha256 checksum output to the formatting options [#2974](https://github.com/buildkite/agent/pull/2974) (@patrobinson)

### Internal

- Dependabot churn: [#2978](https://github.com/buildkite/agent/pull/2978), [#2980](https://github.com/buildkite/agent/pull/2980) (@dependabot[bot])

## [v3.80.0](https://github.com/buildkite/agent/tree/v3.80.0) (2024-09-06)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.79.0...v3.80.0)

### Added

- Support AWS KMS for signing and verifying pipelines [#2960](https://github.com/buildkite/agent/pull/2960) (@wolfeidau)

### Changed

- Allow `buildkite-agent` to run a job when JWK is unavailable but failure behaviour is set to `warn` [#2945](https://github.com/buildkite/agent/pull/2945) (@CheeseStick)

### Fixed

- coda-content-type pass content-type to the server when specified [#2967](https://github.com/buildkite/agent/pull/2967) (@SorchaAbel)
- Updated to support only ECC_NIST_P256 keyspec for initial release [#2973](https://github.com/buildkite/agent/pull/2973) (@wolfeidau)

### Internal

- Dependabot churn: [#2964](https://github.com/buildkite/agent/pull/2964), [#2965](https://github.com/buildkite/agent/pull/2965), [#2952](https://github.com/buildkite/agent/pull/2952), [#2972](https://github.com/buildkite/agent/pull/2972), [#2963](https://github.com/buildkite/agent/pull/2963) (@dependabot[bot])

</details>

### Internal

- Bump golang.org/x/sys from 0.24.0 to 0.25.0 [#1367](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1367) (@dependabot[bot])

## [v6.25.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.25.0) (2024-08-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.24.0...v6.25.0)

### Changed

- Bump agent to v3.79.0 [#1362](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1362) (@wolfeidau)

<details>
<summary>Agent Changelog</summary>

## [v3.79.0](https://github.com/buildkite/agent/tree/v3.79.0) (2024-08-29)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.78.0...v3.79.0)

### Fixed

- Fix error when hook cannot be run due to missing interpreter [#2948](https://github.com/buildkite/agent/pull/2948) (@mcncl)

### Added

- Support for multiple trace context encodings [#2947](https://github.com/buildkite/agent/pull/2947) (@DrJosh9000)

### Internal

- Bump github.com/buildkite/go-pipeline from 0.11.0 to 0.12.0 [#2959](https://github.com/buildkite/agent/pull/2959) (@wolfeidau)
- Dependabot churn: [#2951](https://github.com/buildkite/agent/pull/2951), [#2955](https://github.com/buildkite/agent/pull/2955), [#2949](https://github.com/buildkite/agent/pull/2949), [#2956](https://github.com/buildkite/agent/pull/2956), [#2954](https://github.com/buildkite/agent/pull/2954), [#2950](https://github.com/buildkite/agent/pull/2950), [#2953](https://github.com/buildkite/agent/pull/2953) (@dependabot[bot])

</details>

## [v6.24.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.24.0) (2024-08-21)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.23.0...v6.24.0)

### Changed

- docs: update RootVolumeIops to include gp3 [#1359](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1359) (@joemiller)
- Bump agent to v3.78.0 [#1360](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1360) (@CerealBoy)

### Internal

- Dependabot updates: [#1358](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1358) (@dependabot[bot])

<details>
<summary>Agent Changelog</summary>

## [v3.78.0](https://github.com/buildkite/agent/tree/v3.78.0) (2024-08-20)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.77.0...v3.78.0)

### Fixed

- fix for layout issues with log messages [#2933](https://github.com/buildkite/agent/pull/2933) (@wolfeidau)
- Prevent Cancel from running when a k8s job is cancelled already [#2935](https://github.com/buildkite/agent/pull/2935) (@CerealBoy)
- k8s: Unconditionally set `BUILDKITE_AGENT_ACCESS_TOKEN` [#2942](https://github.com/buildkite/agent/pull/2942) (@DrJosh9000)

### Changed

- Add a bit more context to the debugging for failing signature verify [#2926](https://github.com/buildkite/agent/pull/2926) (@wolfeidau)
- Update description for the 'priority' option for the 'buildkite-agent annotate' command. [#2934](https://github.com/buildkite/agent/pull/2934) (@gilesgas)

### Internal

Dependabot churn: [#2927](https://github.com/buildkite/agent/pull/2927), [#2928](https://github.com/buildkite/agent/pull/2928), [#2929](https://github.com/buildkite/agent/pull/2929), [#2930](https://github.com/buildkite/agent/pull/2930), [#2931](https://github.com/buildkite/agent/pull/2931), [#2937](https://github.com/buildkite/agent/pull/2937), [#2939](https://github.com/buildkite/agent/pull/2939), [#2940](https://github.com/buildkite/agent/pull/2940), [#2943](https://github.com/buildkite/agent/pull/2943) (@dependabot[bot])

</details>

## [v6.23.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.23.0) (2024-08-09)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.22.4...v6.23.0)

### Changed

- Bump agent to v3.77.0 [#1355](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1355) (@wolfeidau)

### Internal

- Dependabot updates: [#1354](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1354) (@dependabot[bot])

<details>
<summary>Agent Changelog </summary>

## [v3.77.0](https://github.com/buildkite/agent/tree/v3.77.0) (2024-08-08)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.76.2...v3.77.0)

</details>

## [v6.22.4](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.22.4) (2024-07-31)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.22.3...v6.22.4)

### Changed

- Bump agent to v3.76.2 [#1353](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1353), [#1351](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1351) (@DrJosh9000)
- Bump Test Splitter version to v0.8.0 [#1349](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1349) (@nprizal)
- Upgrade test-splitter-client to v0.7.3 [#1344](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1344) (@wooly)

<details>
<summary>Agent Changelog </summary>

## [v3.76.2](https://github.com/buildkite/agent/tree/v3.76.2) (2024-08-01)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.76.1...v3.76.2)

> [!NOTE]
> v3.76.0 fixed an issue which caused the HTTP client in the agent to fall back to HTTP/1.1, see [#2908](https://github.com/buildkite/agent/pull/2908). If you need to disable HTTP/2.0 in your environment you can do this using the `--no-http2` flag or matching configuration option.

### Fixed

- Only override TLSClientConfig if set [#2913](https://github.com/buildkite/agent/pull/2913) (@DrJosh9000)

## [v3.76.1](https://github.com/buildkite/agent/tree/v3.76.1) (2024-07-31)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.76.0...v3.76.1)

> [!NOTE]
> v3.76.0 fixed an issue which caused the HTTP client in the agent to fall back to HTTP/1.1, see [#2908](https://github.com/buildkite/agent/pull/2908). If you need to disable HTTP/2.0 in your environment you can do this using the `--no-http2` flag or matching configuration option.

### Changed

- Pass cancel grace period to bootstrap [#2910](https://github.com/buildkite/agent/pull/2910) (@DrJosh9000)

## [v3.76.0](https://github.com/buildkite/agent/tree/v3.76.0) (2024-07-31)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.75.1...v3.76.0)

> [!NOTE]
> This release fixed an issue which caused the HTTP client in the agent to fall back to HTTP/1.1, see [#2908](https://github.com/buildkite/agent/pull/2908). If you need to disable HTTP/2.0 in your environment you can do this using the `--no-http2` flag or matching configuration option.

### Changed

- fix enable http/2 by default as intended by flags [#2908](https://github.com/buildkite/agent/pull/2908) (@wolfeidau)

### Fixed

- Let artifact phase and post-command run in grace period [#2899](https://github.com/buildkite/agent/pull/2899) (@DrJosh9000)

### Internal

- Dependabot updates: [#2902](https://github.com/buildkite/agent/pull/2902), [#2907](https://github.com/buildkite/agent/pull/2907), [#2903](https://github.com/buildkite/agent/pull/2903), [#2904](https://github.com/buildkite/agent/pull/2904), [#2901](https://github.com/buildkite/agent/pull/2901), [#2905](https://github.com/buildkite/agent/pull/2905), [#2896](https://github.com/buildkite/agent/pull/2896), [#2897](https://github.com/buildkite/agent/pull/2897) (@dependabot[bot])

</details>

## [v6.22.3](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.22.3) (2024-07-22)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.22.2...v6.22.3)

### Changed

- Bump Agent to v3.75.1 and Scaler to v1.8.0 [#1345](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1345) (@DrJosh9000)

> [!NOTE]
> Depending on how you upgrade existing stacks, you may not automatically be upgraded to v1.8.0 of Buildkite Agent Scaler. [A work around](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/1172#issuecomment-1697304023) exists for this known issue.

<details>
<summary>Agent Changelog </summary>

## [v3.75.1](https://github.com/buildkite/agent/tree/v3.75.1) (2024-07-22)

[Full Changelog](https://github.com/buildkite/agent/compare/v3.75.0...v3.75.1)

### Fixed

- Fix downloaded artifact permissions [#2894](https://github.com/buildkite/agent/pull/2894) (@DrJosh9000)

</details>

## [v6.22.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.22.2) (2024-07-18)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.22.1...v6.22.2)

### Changed

- Bump agent version to v3.75.0 [#1342](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1342) (@wolfeidau)

### Added

- First pass at adding test-splitter to the elastic-ci linux stack. [#1337](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1337) (@wooly)

### Dependencies

- Bump golang.org/x/sys from 0.21.0 to 0.22.0 [#1340](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1340) (@dependabot[bot])

<details>
<summary>Agent Changelog </summary>
<p><a href="https://github.com/buildkite/agent/compare/v3.74.1...v3.75.0">Full Changelog</a></p>
<h5 id="added">Added</h5>
<ul>
<li>Introduce <code>riscv64</code> architecture <a href="https://github.com/buildkite/agent/pull/2877">#2877</a> (@TimePrinciple)</li>
<li>Add a SHA256SUMS file <a href="https://github.com/buildkite/agent/pull/2890">#2890</a> (@DrJosh9000)</li>
</ul>
<h5 id="changed">Changed</h5>
<ul>
<li>Reject more secrets <a href="https://github.com/buildkite/agent/pull/2884">#2884</a> (@DrJosh9000)</li>
<li>Include repo name in Packages image path <a href="https://github.com/buildkite/agent/pull/2871">#2871</a> (@swebb)</li>
</ul>
<h5 id="fixed">Fixed</h5>
<ul>
<li>Fix some common artifact download bugs <a href="https://github.com/buildkite/agent/pull/2878">#2878</a> (@DrJosh9000)</li>
<li>SUP-2343: remove &quot;retry&quot; example from &quot;buildkite-agent step get&quot; as not valid <a href="https://github.com/buildkite/agent/pull/2879">#2879</a> (@tomowatt)</li>
</ul>
<h5 id="internal">Internal</h5>
<ul>
<li>Log in to buildkite packages right before pushing images <a href="https://github.com/buildkite/agent/pull/2892">#2892</a> (@moskyb)</li>
<li>Update LICENSE.txt <a href="https://github.com/buildkite/agent/pull/2885">#2885</a> (@wooly)</li>
<li>Remove Packagecloud agent publish steps from agent pipeline <a href="https://github.com/buildkite/agent/pull/2873">#2873</a> (@tommeier)</li>
<li>Release Docker images on Buildkite Packages <a href="https://github.com/buildkite/agent/pull/2837">#2837</a> (@swebb)</li>
<li>Fix the OIDC login for Packages <a href="https://github.com/buildkite/agent/pull/2875">#2875</a> (@swebb)</li>
<li>Fix the Packages registry name <a href="https://github.com/buildkite/agent/pull/2874">#2874</a> (@swebb)</li>
<li>Fix image name when pushing to Buildkite packages <a href="https://github.com/buildkite/agent/pull/2870">#2870</a> (@swebb)</li>
<li>Dependabot updates: <a href="https://github.com/buildkite/agent/pull/2888">#2888</a>, <a href="https://github.com/buildkite/agent/pull/2887">#2887</a>, <a href="https://github.com/buildkite/agent/pull/2882">#2882</a>, <a href="https://github.com/buildkite/agent/pull/2883">#2883</a>, <a href="https://github.com/buildkite/agent/pull/2880">#2880</a> (@dependabot[bot])</li>
</ul>
</details>

## [v6.22.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.22.1) (2024-07-04)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.22.0...v6.22.1)

### Changed

- bump the agent version to v3.74.1 [#1338](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1338) (@wolfeidau)

### Internal

- Create dependabot.yml, update some Go things [#1332](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1332) (@DrJosh9000)

<details>
<summary>Agent Changelog </summary>
<p><a href="https://github.com/buildkite/agent/compare/v3.74.0...v3.74.1">Full Changelog</a></p>
<h5 id="added">Added</h5>
<ul>
<li>Log public signing key thumbprint and signed step payload <a href="https://github.com/buildkite/agent/pull/2853">#2853</a> (@jordandcarter)</li>
</ul>
<h5 id="fixed">Fixed</h5>
<ul>
<li>Don&#39;t try to early-set env vars <a href="https://github.com/buildkite/agent/pull/2852">#2852</a> (@DrJosh9000)</li>
<li>Convey env vars between k8s containers <a href="https://github.com/buildkite/agent/pull/2851">#2851</a> (@DrJosh9000)</li>
<li>Fix typo in &quot;kuberentes&quot; <a href="https://github.com/buildkite/agent/pull/2836">#2836</a> (@moskyb)</li>
</ul>
<h5 id="internal">Internal</h5>
<ul>
<li>Make the graphql endpoint for <code>buildkite-agent tool sign</code> configurable <a href="https://github.com/buildkite/agent/pull/2841">#2841</a> (@moskyb)</li>
<li>Dependabot updates: <a href="https://github.com/buildkite/agent/pull/2863">#2863</a>, <a href="https://github.com/buildkite/agent/pull/2862">#2862</a>, <a href="https://github.com/buildkite/agent/pull/2857">#2857</a>, <a href="https://github.com/buildkite/agent/pull/2860">#2860</a>, <a href="https://github.com/buildkite/agent/pull/2864">#2864</a>, <a href="https://github.com/buildkite/agent/pull/2856">#2856</a>, <a href="https://github.com/buildkite/agent/pull/2867">#2867</a>, <a href="https://github.com/buildkite/agent/pull/2846">#2846</a>, <a href="https://github.com/buildkite/agent/pull/2848">#2848</a>, <a href="https://github.com/buildkite/agent/pull/2847">#2847</a>, <a href="https://github.com/buildkite/agent/pull/2845">#2845</a>, <a href="https://github.com/buildkite/agent/pull/2840">#2840</a>, <a href="https://github.com/buildkite/agent/pull/2844">#2844</a>, <a href="https://github.com/buildkite/agent/pull/2842">#2842</a>, <a href="https://github.com/buildkite/agent/pull/2843">#2843</a>, <a href="https://github.com/buildkite/agent/pull/2849">#2849</a> (@dependabot[bot])</li>
</ul>
</details>

## [v6.22.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.22.0) (2024-06-19)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.21.0...v6.22.0)

### Added

- Add new stack parameter for enabling dualstack docker [PLT-2325] [#1306](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1306) (@yob)

### Changed

- Upgrade agent to 3.74.0 [#1328](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1328) (@zhming0)

<details>
<summary>Agent Changelog </summary>
<p><a href="https://github.com/buildkite/agent/compare/v3.73.1...v3.74.0">Full Changelog</a></p>
<h5 id="security">Security</h5>
<ul>
<li>⚠️ When using <code>artifact download</code>, artifacts that were uploaded with paths containing <code>..</code> will no longer be able to traverse up from the destination path. This change is unlikely to break the vast majority of pipelines, however if you are relying on <code>..</code> for path traversal and cannot fix your pipeline, you can enable the new experiment <code>allow-artifact-path-traversal</code> <a href="https://github.com/buildkite/agent/pull/2815">#2815</a> (@DrJosh9000)</li>
<li>Redact Job API token like other env vars <a href="https://github.com/buildkite/agent/pull/2834">#2834</a> (@DrJosh9000)</li>
</ul>
<h5 id="added">Added</h5>
<ul>
<li>Add logs to allowed-[repositories|plugins] <a href="https://github.com/buildkite/agent/pull/2810">#2810</a> (@jakubm-canva)</li>
</ul>
<h5 id="fixed">Fixed</h5>
<ul>
<li>Fix error in k8s after job completes <a href="https://github.com/buildkite/agent/pull/2804">#2804</a> (@DrJosh9000)</li>
</ul>
<h5 id="changed">Changed</h5>
<ul>
<li>PTY rows/cols increased <a href="https://github.com/buildkite/agent/pull/2806">#2806</a> (@pda)</li>
<li>Dont sign initial steps with interpolations <a href="https://github.com/buildkite/agent/pull/2813">#2813</a> (@moskyb)</li>
</ul>
<h5 id="internal">Internal</h5>
<ul>
<li>kubernetes-exec is now a flag <a href="https://github.com/buildkite/agent/pull/2814">#2814</a> (@DrJosh9000)</li>
<li>shell logger: Use fmt functions once <a href="https://github.com/buildkite/agent/pull/2805">#2805</a> (@DrJosh9000)</li>
<li>Update deprecated import <a href="https://github.com/buildkite/agent/pull/2811">#2811</a> (@DrJosh9000)</li>
<li>Use Rand per-test in agent/plugin/error_test.go <a href="https://github.com/buildkite/agent/pull/2795">#2795</a> (@moskyb)</li>
<li>Publish debian and rpm packages to Buildkite Packages <a href="https://github.com/buildkite/agent/pull/2824">#2824</a> <a href="https://github.com/buildkite/agent/pull/2826">#2826</a> <a href="https://github.com/buildkite/agent/pull/2831">#2831</a> <a href="https://github.com/buildkite/agent/pull/2830">#2830</a> <a href="https://github.com/buildkite/agent/pull/2833">#2833</a> (@sj26)</li>
<li>Dependabot updates: <a href="https://github.com/buildkite/agent/pull/2809">#2809</a>, <a href="https://github.com/buildkite/agent/pull/2816">#2816</a>, <a href="https://github.com/buildkite/agent/pull/2800">#2800</a>, <a href="https://github.com/buildkite/agent/pull/2801">#2801</a>, <a href="https://github.com/buildkite/agent/pull/2802">#2802</a>, <a href="https://github.com/buildkite/agent/pull/2803">#2803</a>, <a href="https://github.com/buildkite/agent/pull/2787">#2787</a>, <a href="https://github.com/buildkite/agent/pull/2798">#2798</a>, <a href="https://github.com/buildkite/agent/pull/2808">#2808</a>, <a href="https://github.com/buildkite/agent/pull/2827">#2827</a> <a href="https://github.com/buildkite/agent/pull/2817">#2817</a>, <a href="https://github.com/buildkite/agent/pull/2818">#2818</a>, <a href="https://github.com/buildkite/agent/pull/2819">#2819</a>, <a href="https://github.com/buildkite/agent/pull/2822">#2822</a>, <a href="https://github.com/buildkite/agent/pull/2829">#2829</a>, <a href="https://github.com/buildkite/agent/pull/2832">#2832</a>, <a href="https://github.com/buildkite/agent/pull/2835">#2835</a> (@dependabot[bot])</li>
</ul>
</details>

> [!IMPORTANT]
> When using `artifact download`, artifacts that were uploaded with paths containing `..` will no longer be able to traverse up from the destination path. This change is unlikely to break the vast majority of pipelines, however if you are relying on `..` for path traversal and cannot fix your pipeline, you can enable the new experiment `allow-artifact-path-traversal`

### Fixed

- Lazy-unmount /tmp before masking [#1327](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1327) (@DrJosh9000)

### Dependencies

- Bump Docker buildx to v0.15.0 [#1329](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1329) (@rianmcguire)

## [v6.21.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.21.0) (2024-05-27)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.20.0...v6.21.0)

### Changed

- Bump agent version to 3.73.1 [#1323](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1323) [#1321](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1321) [#1320](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1320) (@DrJosh9000 + @moskyb)

## [v6.20.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.20.0) (2024-05-03)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.19.0...v6.20.0)

### Fixed

- Fix windows agent not restarting [#1318](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1318) (@patrobinson)
- Fix SSH key clearance in buildkite-ami.pkr.hcl [#1316](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1316) (@Gezi-lzq @123sarahj123)

### Dependencies

- Bump Docker buildx to v0.14.0 and Docker Compose to v2.27.0 [#1317](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1317) (@orien)

## [v6.19.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.19.0) (2024-04-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.18.0...v6.19.0)

### Changed

- Bump agent version [#1314](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1314) (@patrobinson)
- Only allow SSH to reach Packer instance from Elastic Stack [#1308](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1308) (@steveh)
- Restore "Packer Builder" tag for Packer instances [#1307](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1307) (@steveh)

## [v6.18.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.18.0) (2024-03-28)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.17.0...v6.18.0)

### Changed

- Bump agent version to v3.67.0 [#1303](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1303) (@DrJosh9000)

## [v6.17.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.17.0) (2024-03-14)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.16.0...v6.17.0)

### Changed

- Bump Docker to v25.0.3 from repositories configured for the [Base Amazon Linux 2023 AMI](https://docs.aws.amazon.com/linux/al2023/release-notes/relnotes-2023.3.20240304.html)
- Update agent to 3.66 [#1301](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1301) (@moskyb) [#1295](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1295) (@matthewborden)
- Bump Docker buildx to v0.13.0 and Docker Compose to v2.24.6 [#1299](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1299) (@orien)
- Update ECR plugin to v2.8.0 [#1300](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1300) (@lucaswilric)

## [v6.16.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.16.0) (2024-02-15)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.15.0...v6.16.0)

### Changed

- Bump agent version to v3.63.0 [#1292](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1292) (@DrJosh9000)

## [v6.15.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.15.0) (2024-02-02)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.14.0...v6.15.0)

### Security

- For linux, the Base AMI has been updated to [Amazon Linux 2023.3.20240131](https://docs.aws.amazon.com/linux/al2023/release-notes/relnotes-2023.3.20240131.html) which fixes [CVE-2024-21626](https://nvd.nist.gov/vuln/detail/CVE-2024-21626).

### Added

- Support configurable log retention for scaler with the `LogRetentionDays` parameter. [#1278](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1278) (@grahamc)

### Fixed

- Fix path for cfn-env on windows elastic stack did not always work [#1286](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1286) (@triarius)

## [v6.14.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.14.0) (2024-01-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.13.0...v6.14.0)

### Added

- A parameter, `RootVolumeThroughput`, to be set for gp3 root volumes [#1282](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1282) (@cmanou)

### Changed

- Allow specifying IOPS for gp3 [#1283](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1283) (@bradleyayers)

### Dependencies

- Bump buildx to v0.12.1 and docker-compose to v2.24.4 [#1284](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1284) (@triarius)

## [v6.13.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.13.0) (2024-01-23)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.12.0...v6.13.0)

### Dependencies

- Bump agent version to v3.62.0 [#1280](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1280) (@tessereth)

## [v6.12.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.12.0) (2023-12-14)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.11.0...v6.12.0)

### Added

- Add MountTmpfsAtTmp parameter [#1274](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1274) (@DrJosh9000)

### Dependencies

- Bump buildkite-agent to v3.61.0 [#1275](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1275) (@DrJosh9000)

## [v6.11.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.11.0) (2023-12-07)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.10.0...v6.11.0)

### Added

- BuildkiteAgentCancelGracePeriod option to linux stack [#1258](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1258) (@njgrisafi)
- RootVolumeIops parameter to allow io1 and io2 RootVolumeTypes [#1269](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1269) (@triarius)

### Fixed

- Allow hyphens in all `InstanceTypes` values [#1266](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1266) (@pH14)

### Dependencies

- Bump agent to v3.60.1 [#1260](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1260) (@DrJosh9000) [#1265](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1265) (@moskyb) [#1271](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1271) (@triarius)
- Bump buildx to v0.12.0 [#1262](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1262) (@triarius)
- Bump docker-compose to v2.23.3 [#1272](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1272) (@triarius)

### Internal

- Launch test elastic stacks using templates from S3 [#1267](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1267) (@moskyb)
- Ensure tag builds have the tag [#1259](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1259) (@triarius)

## [v6.10.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.10.0) (2023-11-02)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.9.0...v6.10.0)

### Added

- Enable optionally changing EC2 Instance Types used for AMI Creation [#1252](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1252) (@tomowatt)
- Add support for graviton3 with local nvme [#1253](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1253) (@joemiller)

### Fixed

- Build fix-perms in Makefile [#1254](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1254) (@DrJosh9000)

### Changed

- Bump agent version to v3.58.0 [#1256](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1256) (@DrJosh9000)

### Internal

- Mention docker 20.10.25 to 24.0.5 upgrade in v6.8.0 changelog [#1249](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1249) (@yob)

## [v6.9.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.9.0) (2023-10-23)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.8.0...v6.9.0)

### Fixed

- Instances in ASGs at their minimum capacity will now be correctly terminated when `BuildkiteTerminateInstanceAfterJob` is enabled [#1245](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1245)
- Fix ScalerEventSchedulePeriod was missing from interface [#1243](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1243)

### Changed

- Update buildkite-agent to v3.57.0 [#1247](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1247) (@moskyb)
- Add more missing service role IAM permissions [#1244](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1244) (@triarius)

### Internal

- Update README to show we are on Amazon Linux 2023 now [#1246](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1246) (@triarius)

## [v6.8.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.8.0) (2023-10-19)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.7.1...v6.8.0)

### Changed

- Bump Agent Scaler version to v1.7.0. This updates the lambda runtime to `provided.al2` from the deprecated `go1.x` [#1236](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1236) (@HugeIRL)
  Note: depending on how you upgrade existing stacks, you may not automatically be upgraded to v1.7.0 of Buildkite Agent Scaler. See [here](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/1172#issuecomment-1697304023) for a work around to this known issue.
- Bump buildkite-agent to v3.56.0 [#1237](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1237) (@triarius)
- Bump docker-compose to v2.22.0 [#1234](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1234) (@jkburges)
- Improve logging for startup scripts on linux [#1230](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1230) (@triarius)
- Wrap quotes around AWS::StackName [#1238](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1238) (@n-tucker)
- Docker upgraded from from 20.10.25 to 24.0.5 [Amazon Linux 2023 changelog](https://docs.aws.amazon.com/linux/al2023/release-notes/relnotes-2023.2.20230920.html)

### Fixed

- Fix rsyslog was missing from base AMI [#1240](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1240) (@peter-svensson)
- Fix Service Role was missing some permissions [#1192](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1192) (@philnielsen) [#1233](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1233) (@triarius)
- Fix hyphens were not allowed in InstanceTypes [#1228](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1228) (@nitrocode)
- Fix qemu binfmt image is pulled during instance startup [#1231](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1231) (@triarius)

### Internal

- Fix Windows AMI build failed [#1239](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1239) (@triarius)
- Add test stack remover script [#1226](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1226) (@moskyb)
- Add a step to CI to check files have been formatted with shfmt [#1232](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1232) (@triarius)

## [v6.7.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.7.1) (2023-09-20)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.7.0...v6.7.1)

### Security

⚠️ This release fixes a medium-severity security vulnerability. We recommend upgrading to v6.7.1 or v5.22.5.

- Affected versions: All prior versions of Elastic CI Stack (except v5.22.5). v6.7.0 and v5.22.4 contained a partial fix.
- Impact: Privilege escalation to root on Linux agent instances
- Required privileges: Users that can run user-controlled commands on agents (e.g. by pushing a branch to a repo that triggers a build with those changes)
- Attack vector: A specially crafted build can abuse the `fix-buildkite-agent-builds-permissions` script to run commands as root on subsequent builds
- Fix: Improved input validation and file handling [#1219](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1219), [#1221](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1221) (@DrJosh9000)
- Alternative workarounds: Deploy a [pre-bootstrap hook](https://buildkite.com/docs/agent/v3/securing#strict-checks-using-a-pre-bootstrap-hook) to prevent execution of `fix-buildkite-agent-builds-permissions` during a build

## [v5.22.5](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.22.5) (2023-09-14)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.22.4...v5.22.5)

### Security

⚠️ This release fixes a medium-severity security vulnerability (same as described in v6.7.1).

- Fix: Improved input validation and file handling [#1220](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1220) (@DrJosh9000)

## [v6.7.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.7.0) (2023-09-14)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.6.0...v6.7.0)

### Security

⚠️ This release **partially** fixes a medium-severity security vulnerability. We recommend upgrading to v6.7.1 or v5.22.5.

### Changed

- Prevent permission script acting on symlinks [#1212](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1212) (@DrJosh9000)
- Update to scaler v1.6.0 [#1213](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1213) (@DrJosh9000)
- Bump buildkite-agent to v3.55.0 [#1214](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1214) (@DrJosh9000)

### Internal

- Fix ami_source_filter [#1211](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1211) (@DrJosh9000)

## [v5.22.4](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.22.4) (2023-09-14)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.22.3...v5.22.4)

### Security

⚠️ This release **partially** fixes a medium-severity security vulnerability (same as described in v6.7.1). We recommend upgrading to v6.7.1 or v5.22.5.

### Changed

- Prevent permission script acting on symlinks [#1215](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1215) (@DrJosh9000)

## [v6.6.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.6.0) (2023-09-07)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.5.0...v6.6.0)

### Fixed

- Fix instance storage mount script fails when instance storage not available [#1206](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1206) (@triarius)

### Changed

- Bump buildkite-agent to v3.54.0 [#1207](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1207) (@DrJosh9000)

## [v6.5.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.5.0) (2023-08-31)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.4.0...v6.5.0)

### Changed

- Bump buildkite-agent to v3.53.0 [#1204](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1204) (@DrJosh9000)

## [v6.4.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.4.0) (2023-08-24)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.3.0...v6.4.0)

### Changed

- Bump docker-compose to v2.20.3 [#1201](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1201) (@triarius)
- Bump buildkite-agent to v3.52.1 [#1200](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1200) (@triarius)
- Change the Community Slack links in documentation to Forum ones [#1199](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1199) (@mcncl)

### Internal

- Prevent tag builds from publishing a latest template when they are not "on the main branch" [#1197](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1197) (@triarius)

## [v6.3.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.3.0) (2023-08-16)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.2.0...v6.3.0)

### Changed

- Bump buildkite-agent to v3.51.0 [#1193](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1193) (@triarius)
- Bump `git-lfs` to v3.4.0 [#1191](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1191) (@triarius)

### Fix

- Fix `mdadm` is not installed, leading to broken instance storage when there is more than one volumes [#1190](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1190) (@triarius)

### Internal

- Incorporated CHANGELOG for v5.22.3 [#1189](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1189) (@triarius)

## [v6.2.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.2.0) (2023-08-09)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.1.0...v6.2.0)

### Changed

- Change base image to Windows Server 2019 w/o containers and install Docker CE (v24.0.5) [#1180](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1180) (@triarius)
- Add cost allocation tags to EBS volumes [#1171](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1171) (@keatmin)

### Fixed

- Add missing authorized keys systemd units [#1184](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1184) (@sj26)
- Fix instance storage docker dir not created [#1181](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1181) (@triarius)
- Fix `set -e` fails from environment hooks [#1179](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1179) (@triarius)

## [v6.1.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.1.0) (2023-08-01)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v6.0.0...v6.1.0)

### Changed

- Bump buildkite-agent to v3.50.4 [#1177](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1177) (@DrJosh9000)
- Disable client side pager for aws-cli v2 for the buildkite-agent user [#1174](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1174) (@triarius)
- Add `ScalerMinPollInterval` param [#1173](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1173) (@amartani)

## [v6.0.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v6.0.0) (2023-07-26)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.22.2...v6.0.0)

### Changed

- Upgrade base image to Amazon Linux 2023 [#1122](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1122) (@triarius)
  - Many packages have been added, upgraded, or removed since Amazon Linux 2. We've explicitly called out what's been intentionally left out by us below. Refer to [docs.aws.amazon.com/linux/al2023/ug/compare-with-al2.html](https://docs.aws.amazon.com/linux/al2023/ug/compare-with-al2.html) for the changes Amazon have made.
- Publish template to both `main` and `master` [#1129](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1129) (@triarius)
- Increase job cancel grace period to 60s [#1144](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1144) (@triarius)
- Allow the `MaxSize` to be 0 [#1140](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1140) (@triarius)
- Default EC2 instance names to stack name [#1137](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1137) (@triarius)
- Rename the parameter `InstanceType` to `InstanceTypes` [#1138](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1138) (@triarius)
- Rename the parameter `ManagedPolicyARN` to `ManagedPolicyARNs` [#1138](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1138) (@triarius)
- Rename the parameter `SecurityGroupId` to `SecurityGroupIds` [#1128](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1128) (@triarius)
- Rename the parameter `EnableAgentGitMirrorsExperiment` to `BuildkiteAgentEnableGitMirrors` [#1123](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1123) (@triarius)
- Enable the `ansi-timestamps` setting if and only if `BuildkiteAgentTimestampLines` parameter is `"false"` [#1132](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1132) (@triarius)
- Bump buildkite-agent-scaler to v1.5.0 [#1169](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1169) (@tomellis91)
- Bump docker compose to v2.20.2 [#1150](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1150) (@triarius)
- Bump buildx to v0.11.2 [#1150](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1150) (@triarius)

### Added

- Support running and building multi-platform docker images [#1139](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1139) [#1122](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1122) [#1149](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1149) (@triarius)
- Support i4g instance types [#1138](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1138) (@triarius)
- Added the parameter `SpotAllocationStrategy` [#1130](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1130) (@triarius)
- Added the parameter `ScalerEventScheduleRate` to control rate at which buildkite-agent-scaler is invoked [#1169](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1169) (@tomellis91)

### Fixed

- Guard against `BUILDKITE_AGENT_ENABLE_GIT_MIRRORS` not being set in startup script [#1135](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1135) (@triarius)

### Removed

- Remove deprecated `SpotPrice` parameter [#1130](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1130) (@triarius)
- Removed packages. These packages are either not available on Amazon Linux 2023, or not installed by default on the base image we use. We have decided to not install them as suitable replacements may be found.
  - Python 2
  - OpenSSL v1.0
  - AWS CLI v1
  - Docker-Compose v1
    - The `docker-compose` executable will prepend the `--compatibility` flag to docker-compose v2 [#1148](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1148) (@triarius)
  - Cronie

## [v5.22.3](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.22.3) (2023-08-10)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.22.2...v5.22.3)

### Changed

- Bump buildkite-agent to v3.50.4 [#1186](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1186) (@triarius)
- Use windows server 2019 base image and docker ce [#1187](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1187) (@triarius)

## [v5.22.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.22.2) (2023-07-24)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.22.1...v5.22.2)

### Changed

- Bump buildkite-agent to v3.50.3 [#1164](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1164) (@DrJosh9000)

### Internal

- Set `allow_dependency_failure: true` on stack cleanup jobs [#1159](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1159) (@triarius)

## [v5.22.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.22.1) (2023-07-21)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.22.0...v5.22.1)

### Changed

- Bump buildkite-agent to v3.50.2 [#1161](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1161) (@triarius)

## [v5.22.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.22.0) (2023-07-20)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.21.0...v5.22.0)

### Changed

- Bump buildkite-agent to v3.50.1 [#1157](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1157) (@DrJosh9000)
- Handle hard failures (eg. kernel panic) during bootstrap [#1143](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1143) (@trvrnrth)
- Backport de-experimentifying git-mirrors [#1141](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1141) (@triarius)
- Enable ansi-timestamps iff BuildkiteAgentTimestampLines is false [#1132](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1132) (@triarius)
- Don't (re)install docker (on Windows) [#1136](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1136) (@triarius)

## [v5.21.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.21.0) (2023-05-25)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.20.0...v5.21.0)

### Changed

- Bump `buildkite-agent` to v3.47.0 [#1120](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1120) (@DrJosh9000)
- Bumping python from 3.7 to 3.10 [#1117](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1117) (@123sarahj123)
- Bump Docker buildx from 0.10.4 to 0.10.5 [#1119](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1119) (@orien)
- Bump `buildkite-agent-scaler` to v1.4.0 [#1118](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1118) (@triarius)

## [5.20.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/5.20.0) (2023-05-05)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.19.0...5.20.0)

### Changed

- Bump buildkite-agent to v3.46.0 [#1114](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1114) (@moskyb)
- Update description of BuildkiteAdditionalSudoPermissions parameter [#1113](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1113) (@triarius)

### Fixed

- Error with docker experimental CLI [#1106](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1106) (@moskyb)

## [v5.19.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.19.0) (2023-04-24)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.18.0...v5.19.0)

### Added

- A parameter for buildkite-agent-scaler edition and version [#1104](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1104) (@triarius)

### Fixed

- Stack failed to create because it tried to create an ACL on S3 [#1109](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1109) (@saviogl)

## [v5.18.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.18.0) (2023-03-23)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.17.0...v5.18.0)

### Changed

- Bump buildkite-agent to v3.45.0 [#1101](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1101) (@triarius)
- Bump Docker buildx from 0.10.3 to 0.10.4 [#1100](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1100) (@orien)
- Explicitly disabled public access ACLs for managed secrets buckets [#1099](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1099) (@triarius)

## [v5.17.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.17.0) (2023-02-28)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.16.1...v5.17.0)

### Added

- Support for c7gn, m7g, and r7g instance type classes with the arm64 AMI [#1095](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1095) (@triarius)
- Customise the Name tag on EC2 instances spawned by the ASG with the new InstanceName parameter [#1088](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1088) (@fd-jonathanlinn)

### Changed

- Buildkite Agent v3.44.0 [#1097](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1097) (@DrJosh9000)
- Upgrades: Docker for Linux v20.10.23, Docker compose v2.16.0, buildx v0.10.3, Linux kernel v5.15 (@mumumumu, @orien, @triarius)
- And other minor cleanups! (@moskyb, @triarius)

### Fixed

- Correct invalid SSM policy action [#1087](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1087) (@jsleeio)

## [v5.16.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.16.1) (2023-01-20)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.16.0...v5.16.1)

### Changed

- Bump buildkite-agent to v3.43.1 [#1083](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1083) (@moskyb)

## [v5.16.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.16.0) (2023-01-19)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.15.0...v5.16.0)

### Security

- Git is updated to v2.39.1 to address [recent vulnerabilities](https://github.blog/2023-01-17-git-security-vulnerabilities-announced-2/) [#1077](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1077) (@triarius)

### Added

- Access logs are now pushed to Cloudwatch for Linux instances [#1075](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1075) (@moskyb)

### Changed

- Bump buildkite-agent to v3.43.0 [#1079](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1079) (@DrJosh9000)

## [v5.15.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.15.0) (2023-01-06)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.14.0...v5.15.0)

### Added

- Enable default bucket encryption for s3 and enforce SSL [#1050](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1050) (@ckornacker)

### Changed

- Bump buildkite-agent to v3.42.0 [#1073](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1073) (@mitchbne)
- Bump Docker buildx from 0.8.2 to 0.9.1 [#1071](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1071) (@orien)
- Bump lifecycled to v3.3.0 [#1065](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1065) (@triarius)

## [v5.14.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.14.0) (2022-11-29)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.13.0...v5.14.0)

### Added

- Add property to indicate if the EBS volume is encrypted [#1057](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1057) (@pzeballos)
- Enable GroupDesiredCapacity metric collection on ASGs by default [#1064](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1064) (@atticus-rippling)

### Changed

- Bump buildkite-agent to v3.41.0 [#1069](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1069) (@triarius)

## [v5.13.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.13.0) (2022-11-10)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.12.0...v5.13.0)

### Changed

- Bump buildkite-agent to v3.40.0 [#1060](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1060) (@DrJosh9000)

## [v5.12.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.12.0) (2022-11-08)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.11.2...v5.12.0)

### Added

- Add docker compose v2 to linux [#1052](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1052) (@donbobka)

## [v5.11.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.11.2) (2022-10-17)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.11.1...v5.11.2)

### Fixed

- Fix log collector date command [#1048](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1048) (@jeremybumsted)

### Changed

- Bump buildkite-agent to v3.39.1 [#1054](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1054) (@triarius)

### Security

- buildkite-agent v3.39.1 contains a security update. [buildkite/agent #1781](https://github.com/buildkite/agent/pull/1781)

## [v5.11.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.11.1) (2022-08-11)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.11.0...v5.11.1)

### Fixed

- Fix permissioning error on agent scaler [#1044](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1044) (@richardkeit)

### Changed

- Add groupless cloudformation params to groups [#1042](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1042) (@moskyb)

## [5.11.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/5.11.0) (2022-07-22)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.10.0...5.11.0)

### Added

- Add code of conduct [#1038](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1038) (@moskyb)
- More advanced config options [#1030](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1030) (@moskyb)
  - A way to specify arbitrary environment variables for the agent to consume
  - The ability to specify a tracing backend for the agent to use

### Changed

- Bump buildkite-agent to v3.38.0 [#1040](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1040) (@moskyb)

### Fixed

- Add a missing permission in the service role, allowing the stack to tag lambdas [#1039](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1039) (@hcho3)

## [v5.10.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.10.0) (2022-07-13)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.9.0...v5.10.0)

### Security

- Ensure `BUILDKITE_AGENT_TOKEN` is redacted from start-up logs to CloudWatch [#1032](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1032) (@moskyb)

### Added

- Permissions boundary for Autoscaling application [#984](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/984) (@kwong-chong-lfs)

### Changed

- Bump buildkite-agent to v3.37.0 [#1035](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1035) (@pda)
- Update docker version 20.10.17 [#1033](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1033) (@hari2192)

### Fixed

- Fix IAM permissions for SSM session [#987](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/987) (@ouranos)

## [v5.9.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.9.0) (2022-05-31)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.8.2...v5.9.0)

### Added

- Allow accessing tags via instance metadata [#1016](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1016) (@jchanam)
- Add option to enable detailed EC2 monitoring [#1007](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1007) (@threesquared)
- Log collector for support/debugging [#1017](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1017) + [#1020](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1020) (@jeremybumsted)

### Changed

- Update buildkite-agent v3.35.2 -> v3.36.1 [#1021](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1021) [#1025](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1025) (@moskyb)
- Bump Linux Kernel from 4.14 to 5.10 [#994](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/994) (@orien)

## [v5.8.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.8.2) (2022-04-27)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.8.1...v5.8.2)

### Changed

- Update docker [#1011](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1011) (@moskyb)
  - Linux v20.10.9 -> v20.10.14
  - Windows v20.10.7 -> v20.10.9
- Bump Docker Buildx from 0.7.1 to 0.8.2 [#1003](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1003) (@orien)

## [v5.8.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.8.1) (2022-04-07)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.8.0...v5.8.1)

## Changed

- Update agent version from v3.35.0 to v3.35.2 [#1005](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1005) [#1009](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1009) (@moskyb)
- Add quotes around AWS variables [#1008](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/1008) (@ctgardner)

## [v5.8.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v5.8.0) (2022-03-28)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.7.2...v5.8.0)

### Added

- Customise docker address pools to use more, slightly smaller networks rather than a few big ones [#968](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/968) (@ouranos)
- Add support for additional ARM/Graviton instance types: `c7g`, `g5g`, `lm4gn`, `lm4gen`, and `x2gd` [#981](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/981) [#979](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/979) (@toothbrush + @yob)
- Add SecretsBucketRegion parameter and update s3secrets-hooks [#962](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/962) (@keithduncan)
- Add docs on updating the different components [#957](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/957) (@keithduncan)

### Changed

- `autoscaling:DescribeAutoScalingInstances` can now only be applied to all resources [#989](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/989) (@jeremiahsnapp)
- Bump buildx from 0.5.1 to 0.7.1 [#975](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/975) (@orien)
- Quieten Fixing permissions header log group [#965](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/965) (@keithduncan)
- Update issue templates [#947](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/947) (@keithduncan)
- Update agent version from 3.33.3 to v3.35.0 [#990](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/990) [#999](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/999) (@moskyb)

### Security

- Create SECURITY.md [#948](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/948) (@keithduncan)

### Fixed

- Overwrite /usr/bin/buildkite-agent symlink if it already exists [#970](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/970) (@chefsale)

## [v5.7.2](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.7.1...v5.7.2) (2021-10-29)

### Changed

- Upgrade Docker for Linux (20.10.9) and Windows (20.10.7) [#954](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/954) (@eleanorakh)
- Upgrade docker-compose for Linux (1.29.2) and Windows (1.29.2) [#954](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/954) (@eleanorakh)

### Fixed

- `BuildkiteAgentTokenParameterStorePath` support for AWS Secrets Manager SSM references [#955](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/955) (@eleanorakh)
- Build failures originating from the S3 Secrets hook [#956](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/956) (@eleanorakh)

## [v5.7.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.7.0...v5.7.1) (2021-10-14)

### Added

- Add new docs links to template file

## [v5.7.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.6.1...v5.7.0) (2021-09-29)

### Added

- Support for storing builds, git-mirrors, and Docker on NVMe Instance Storage [#557](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/557) ([@lox](https://github.com/lox))
- Retried login for ECR and generic Docker registries [#930](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/930)
- Experimental CloudFormation service role, listing the IAM Actions required to create, update, and delete the template [#926](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/926)
- A README feature matrix for Linux and Windows [#910](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/910)
- qemu and binfmt hooks for cross-architecture Docker image builds [#903](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/903)
- Tag pins for the included plugin [#906](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/906) ([@nitrocode](https://github.com/nitrocode))
- Support for AWS SSM sessions [#905](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/905) ([@xiaket](https://github.com/xiaket))

### Changed

- Included buildkite-agent from v3.32.3 to v3.33.3 [#932](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/932)
- `EnableDockerExperimental` also enables Docker CLI experimental mode [#911](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/911)

### Fixed

- A frequent source of build interruption caused by scale-in [#923](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/923)
- A resource ordering issue preventing instances from self terminating when a stack [#928](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/928)
- Support for `BuildkiteAdditionalSudoPermissions` with spaces [#916](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/916) ([@twunderlich-grapl](https://github.com/twunderlich-grapl))
- Finish the git lfs install [#912](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/912) ([@pauldraper](https://github.com/pauldraper))

## [v5.6.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.6.0...v5.6.1) (2021-09-02)

## Fixed

- Missed parameter `BuildkiteAgentTokenParameterStoreKMSKey` in `Autoscaling` nested cloudformation template [#901](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/901)

## [v5.6.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.5.1...v5.6.0) (2021-08-31)

### Added

- Cross-region secrets bucket support to git-credentials-s3-secrets [elastic-ci-stack-s3-secrets-hooks#48](https://github.com/buildkite/elastic-ci-stack-s3-secrets-hooks/pull/48)
- AssumeRole support in the ECR Login plug-in [ecr-buildkite-plugin#69](https://github.com/buildkite-plugins/ecr-buildkite-plugin/pull/69)

### Changed

- Instance IAM Profile role permissions to be more tightly scoped [#800](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/800) ([@nitrocode](https://github.com/nitrocode))
- Import buildkite-lambda-scaler from the Severless Application Repository [#685](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/685)
- The built-in environment hook no longer overwrites `AWS_REGION` and `AWS_DEFAULT_REGION` if already present [#892](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/892) ([@toothbrush](https://github.com/toothbrush))
- Included buildkite-agent from 3.32.1 to 3.32.3

### Fixed

- Hourly disk check script on Linux [#898](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/898)
- git-credentials-s3-secrets on Windows [elastic-ci-stack-s3-secrets-hooks#47](https://github.com/buildkite/elastic-ci-stack-s3-secrets-hooks/pull/47)
- PowerShell hook support on Windows [agent#1497](https://github.com/buildkite/agent/pull/1497)

## [v5.5.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.5.0...v5.5.1) (2021-08-06)

### Changed

- Included buildkite-agent from 3.32.0 to 3.32.1

### Fixed

- A source of unexpected instance termination causing build failures [#888](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/888)

## [v5.5.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.4.0...v5.5.0) (2021-07-30)

### Added

- Template validation rules for the Buildkite Agent token [#873](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/873)
- Secret redaction in build logs [agent#1452](https://github.com/buildkite/agent/pull/1452)
- Support for the `pre-bootstrap` Buildkite Agent Lifecycle Hook [agent#1456](https://github.com/buildkite/agent/pull/1456)

### Changed

- Included buildkite-agent from 3.30.0 to 3.32.0 [#876](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/876) ([keithduncan](https://github.com/keithduncan))

### Fixed

- Remove logging of the Buildkite Agent token to CloudWatch Logs [#879](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/879)
- Cross-region S3 bucket access for secrets [#875](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/875)
- An error when handling zero length `environment` files [elastic-ci-stack-s3-secrets-hooks#42](https://github.com/buildkite/elastic-ci-stack-s3-secrets-hooks/pull/42)
- A hang when loading ssh keys without a trailing newline [elastic-ci-stack-s3-secrets-hooks#44](https://github.com/buildkite/elastic-ci-stack-s3-secrets-hooks/pull/44)

## [v5.4.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.3.2...v5.4.0) (2021-06-30)

### Added

- Docker Buildx [#871](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/871)
- Docs on which user SSH access applies to [#863](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/863) ([@Temikus](https://github.com/Temikus))

### Changed

- Update Buildkite Agent to version 3.30.0 [#868](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/868) ([@esalter](https://github.com/esalter))
- The HttpPutResponseHopLimit from 1 to 2 [#858](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/858)

### Fixed

- The default cost allocation tag value [#859](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/859)

## [v5.3.2](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.3.1...v5.3.2) (2021-06-11)

### Fixed

- Fix s3secrets-helper for Windows [#846](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/846) ([DuBistKomisch](https://github.com/DuBistKomisch))
- Pin Docker systemd configuration to the same Docker version [#849](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/849) ([cmanou](https://github.com/cmanou))
- Excessive instance scaling while waiting for instances to boot

### Changed

- Create S3 secrets bucket only when needed [#844](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/844) ([vgrigoruk](https://github.com/vgrigoruk))

## [v5.3.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.3.0...v5.3.1) (2021-05-05)

### Fixed

- Allow dashes and multiple forward slashes (/) in BuildkiteAgentTokenParameterStorePath [#835](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/835) [#837](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/837) ([nitrocode](https://github.com/nitrocode))

## [v5.3.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.2.0...v5.3.0) (2021-04-28)

### Added

- Support IAM Permissions Boundaries [#767](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/767) [#805](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/805) ([nitrocode](https://github.com/nitrocode))
- Session manager plugin [#818](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/818) ([nitrocode](https://github.com/nitrocode))

### Changed

- Replace awslogs with the cloudwatch-agent [#811](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/811) ([yob](https://github.com/yob))
- Avoid scaling down too aggressively when there are pending jobs in certain conditions [#823](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/823) ([yob](https://github.com/yob))
- Bump docker from 19.03.x to 20.10.x [#826](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/826) ([yob](https://github.com/yob))
- Bump docker-compose on all operating systems to 1.28.x [#825](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/825) ([yob](https://github.com/yob))
- Bump agent from 3.27.0 to 3.29.0 [#827](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/827) ([yob](https://github.com/yob))
- Bump lifecycled from 3.0.2 to 3.2.0 [#824](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/824) ([yob](https://github.com/yob))
- Bump git on windows from 2.22.0 to 2.31.0 [#819](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/819) ([yob](https://github.com/yob))
- Bump ECR plugin to v2.3.0 [#816](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/816) ([chloeruka](https://github.com/chloeruka))
- Documentation improvements [#815](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/815) [#810](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/810) ([acaire](https://github.com/acaire))

### Removed

- Remove unnecessary IAM roles for SNS and SQS [#829](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/829) ([chloeruka](https://github.com/chloeruka))

## [v5.2.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.1.0...v5.2.0) (2021-02-08)

### Added

- [buildkite-agent v3.27.0](https://github.com/buildkite/agent/releases/tag/v3.27.0) [#794](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/794) ([pda](https://github.com/pda))
- agent names use client-side `%spawn` not server-side `%n` for numbering [#794](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/794) ([pda](https://github.com/pda))

- `IMDSv2Tokens` parameter: optional / required [#786](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/786) ([holmesjr](https://github.com/holmesjr)) → [#788](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/788) & [#789](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/789) ([pda](https://github.com/pda))

### Changed

- Default to [`gp3` volumes](https://aws.amazon.com/about-aws/whats-new/2020/12/introducing-new-amazon-ebs-general-purpose-volumes-gp3/), previously `gp2` [#784](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/784) ([yob](https://github.com/yob))

### Fixed

- `c6gn.*` instances recognized as ARM [#785](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/785) ([yob](https://github.com/yob))
- `s3secrets-helper` installation more resilient [#783](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/783) ([shevaun](https://github.com/shevaun))

## [v5.1.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.0.1...v5.1.0) (2020-12-11)

### Added

- Experimental support for ARM instance types (linux only) [#758](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/758) ([yob](https://github.com/yob))
- Support up to four instance types and mixed combinations of Spot/OnDemand instances [#710](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/710) ([yob](https://github.com/yob))
  - The `InstanceType` stack parameter can now be a CSV with up to 4 types
  - The new `OnDemandPercentage` stack parameter can be reduced from 100% (the default) to allow some Spot instances

### Changed

- Update Buildkite Agent to v3.26.0 [#778](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/778) ([JuanitoFatas](https://github.com/JuanitoFatas))
- Speed up secret downloads from S3 (from ~8 seconds to under 1 second) [#772](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/772) ([pda](https://github.com/pda))
- ECR plugin now has its own log group header to make run time visible [#773](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/773) ([pda](https://github.com/pda))

### Fixed

- Avoid IAM changes for some kinds of stack updates (like changing InstanceType) [#781](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/781) ([yob](https://github.com/yob))
- Improved documentation
  - Add BUILDKITE_PLUGIN_S3_SECRETS_BUCKET_PREFIX to README [#775](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/775) ([maatthc](https://github.com/maatthc))
  - Remove outdated advice re AgentsPerInstance [#760](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/760) ([niceking](https://github.com/niceking))

## [v5.0.1](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v5.0.0...v5.0.1) (2020-11-09)

### Fixed

- Retreive agent token from parameter store on windows agents [#762](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/762) ([chrisfowles](https://github.com/chrisfowles))

## [v5.0.0](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.5.0...v5.0.0) (2020-10-26)

### Added

- **Our previously experimental blazing fast lambda scaler is now the default** which makes for much faster scaling in response to pending jobs [#575](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/575) (@lox)
- **EXPERIMENTAL** Windows support on a new Windows Server 2019 based image [#546](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/546), [#632](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/632), [#595](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/595), [#628](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/628), [#614](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/614), [#633](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/633) ([jeremiahsnapp](https://github.com/jeremiahsnapp)) [#670](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/670) ([pda](https://github.com/pda)) [#600](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/600) ([tduffield](https://github.com/tduffield))
  - There is a known issue with graceful handling of spot instances under windows. The agent may not disconnect gracefully, and may appear in the Buildkite UI for a few minutes after they terminate [#752](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/752)
- Support for [buildkite/image-builder](https://github.com/buildkite/image-builder) which can enable you to customize AMIs based off the ones we ship [#692](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/692) ([keithduncan](https://github.com/keithduncan))
- Support for multiple security groups on instances [#667](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/667) ([jdub](https://github.com/jdub))
- AMI and Lambda Scaler support more regions: ap-east-1 (Hong Kong), me-south-1 (Bahrain), af-south-1 (Cape Town), eu-south-1 (Milan) [#718](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/718) ([JuanitoFatas](https://github.com/JuanitoFatas))
- Support for loading BuildkiteAgentTokenPath from AWS Parameter Store [#601](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/601) ([jradtilbrook](https://github.com/jradtilbrook)), [#625](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/625) ([jradtilbrook](https://github.com/jradtilbrook))

### Changed

- Docker configuration is now isolated per-step [#678](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/678) ([patrobinson](https://github.com/patrobinson)) [#756](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/756) ([yob](https://github.com/yob))
- Use EC2 LaunchTemplate instead of a LaunchConfiguration [#589](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/589) ([lox](https://github.com/lox))
- InstanceType default is now `t3.large` (was `t2.nano`) [#699](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/699) ([pda](https://github.com/pda))
- Made ECR hook an `environment` hook (was `pre-command`). [#677](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/677) ([pda](https://github.com/pda))
- Mappings file format has changed to list both Linux and Windows AMIs [#569](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/569) ([lox](https://github.com/lox))
- We now warn instead of hard-fail when there's no configured SSH keys [#669](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/669) ([pda](https://github.com/pda))
- We now only set git-mirrors-path when EnableAgentGitMirrorsExperiment is set [#698](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/698) ([pda](https://github.com/pda))
- Set RootVolumeName appropriately and allow it to be overridden [#593](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/593) ([jeremiahsnapp](https://github.com/jeremiahsnapp))
- Disable AZRebalancing to prevent running instances being terminated unnecessarily [#751](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/751)

### Fixed

- Stop trying to call poweroff after the agent shuts down [#728](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/728) ([yob](https://github.com/yob))
- Update agent config to use `tags-from-ec2-meta-data` [#727](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/727) ([yob](https://github.com/yob))
- Set correct content-type on YAML template files shipped to S3 [#683](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/683) ([kyledecot](https://github.com/kyledecot))
- Fixed introduced issue with SSM permissions [#657](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/657) ([kushmansingh](https://github.com/kushmansingh))
- Add correct cost tags to S3 [#602](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/602) ([hawkowl](https://github.com/hawkowl))
- Fix incorrect yaml syntax for spot instances [#591](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/591) ([lox](https://github.com/lox))

### Dependencies updated

- Bump Buildkite Agent to v3.25.0 [#749](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/749) ([JuanitoFatas](https://github.com/JuanitoFatas))
- Bump Buildkite Agent Scaler to v1.0.2 [#724](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/724) ([JuanitoFatas](https://github.com/JuanitoFatas)) [4fafd8e](https://github.com/buildkite/elastic-ci-stack-for-aws/commit/4fafd8e85a888f0d7b23bb3a1420332fe4e9063c) ([JuanitoFatas](https://github.com/JuanitoFatas))
- Bump docker to v19.03.13 (linux) and v19.03.12 (windows) and docker-compose to v1.27.4 (linux, windows uses [latest choco version](https://chocolatey.org/packages/docker-comp…)) [#719](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/719) ([yob](https://github.com/yob)) [#723](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/723) ([JuanitoFatas](https://github.com/JuanitoFatas))
- Bump bundled plugins to the latest versions [secrets](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/740) [ecr](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/741) [docker login](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/744)

### Removed

- Remove AWS autoscaling in favor of buildkite-agent-scaler [#575](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/575) ([lox](https://github.com/lox)) [#588](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/588) ([jeremiahsnapp](https://github.com/jeremiahsnapp))
- Multiple parameters! See below

### Summary of parameter changes

The following parameters have been **removed** or **reworked**:

- `EnableExperimentalLambdaBasedAutoscaling` was removed (it's the default now)
- `BuildkiteOrgSlug` was removed – the statistics reported by [buildkite-agent-scaler](https://github.com/buildkite/buildkite-agent-scaler/blob/0a127ce221c94ffa703882b233a630ccde67d824/README.md#publishing-cloudwatch-metrics) make it redundant, but consider [buildkite-agent-metrics](https://github.com/buildkite/buildkite-agent-metrics) if you need more detailed metric monitoring
- `BuildkiteTerminateInstanceAfterJobTimeout` is replaced by the more concise `ScaleInIdlePeriod` [#586](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/586) ([jeremiahsnapp](https://github.com/jeremiahsnapp))
- `BuildkiteTerminateInstanceAfterJobDecreaseDesiredCapacity` and `ScaleDownAdjustment` were removed - instances will now always try to decrement the ASG desired count when their waiting period for new jobs has elapsed
- `ScaleUpAdjustment` is replaced by `ScaleOutFactor` as the new lambda scaler calculates how many agents are needed at the time
- `ScaleDownPeriod` and `ScaleCooldownPeriod` are replaced by `ScaleInIdlePeriod`

The following other parameters have been **added**:

- `ScaleOutFactor` (default: `1.0`) is a multiplier that allows you to add extra agents when scaling up is needed
- `ScaleInIdlePeriod` (default: `600` seconds) is used for scale-in by letting idle agents remove themselves from the ASG
- `InstanceOperatingSystem` (default: `linux`) can be used to specify Windows if you need Windows Server 2019 instances
- _Windows-only_ `BuildkiteWindowsAdministrator` (default: `true`) adds the local "buildkite-agent" user account to the local Windows Administrator group
- _optional_ `BuildkiteAgentTokenParameterStorePath` and `BuildkiteAgentTokenParameterStoreKMSKey` are for storing your token in [SSM Parameter Store](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-parameter-store.html) and are an alternative to `BuildkiteAgentToken`
- _optional_ `ScaleOutForWaitingJobs` (default: `false`) can help anticipate future job load and get your instances ready ahead of time

## [v4.5.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.5.0) (2020-07-10)

## Elastic CI Stack for AWS v4.5.0

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.4.0...v4.5.0)

### Changed

- Added ImageIdParameter CloudFormation parameter for SSM Parameter Store image lookup [#691](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/691) (@keithduncan)

## [v4.4.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.4.0) (2020-05-21)

## Elastic CI Stack for AWS v4.4.0

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.3.5...v4.4.0)

### Changed

- Increase the threshold for disk cleanup to 5GB free for 4.3 [#646](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/646) (@huonw)
- Updated buildkite-agent to version 3.21.1 [#687](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/687) (@denbeigh2000)
- Updated docker-compose to version 1.25.1 [#660](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/660) (@dreyks)
- Updated git lfs to 2.10.0 [#668](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/668) (@kushmansingh)

## [v4.3.5](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.3.5) (2019-11-01)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.3.4...v4.3.5)

### Added

- Bump buildkite-agent to v3.13.2 [#644](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/644) (@lox)
- Prune docker builder cache in cleanup [#642](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/642) (@sj26)
- Power off immediately if cloud-init fails [#638](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/638) (@dbaggerman)
- Replaced Linux fixed AMI source with source AMI filter [#636](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/636) (@cawilson)
- Bump docker version to 19.03.2 [#634](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/634) (@PaulLiang1)
- Add cloudformation output exports [#616](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/616) (@jradtilbrook)
- Add python3 and future lib to allow prepping for Python2 EOL [#583](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/583) (@GreyKn)

### Fixed

- Add missing eu-north-1 to lambda mapping [#613](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/613) (@lox)
- Docker experimental needs boolean not string [#611](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/611) (@lox)
- Update ArtifactBucketPolicy to match docs [#607](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/607) (@gough)

## [v4.3.4](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.3.4) (2019-07-28)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.3.3...v4.3.4)

### Changed

- Bump agent to v3.13.2, docker to 19.03 and compose to 1.24.1 [#609](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/609) (@lox)
- Docker experimental needs boolean not string [#610](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/610) (@lox)

## [v4.3.3](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.3.3) (2019-06-01)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.3.2...v4.3.3)

### Changed

- Bump agent to 3.12.0 [#594](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/594) (@lox)

## [v4.3.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.3.2) (2019-04-16)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.3.1...v4.3.2)

### Changed

- Bump agent scaler to support newer regions [#566](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/566) (@lox)

## [v4.3.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.3.1) (2019-04-09)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.3.0...v4.3.1)

### Fixed

- Add back us-east-1 to regions [#563](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/563) (@ksindi)

## [v4.3.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.3.0) (2019-04-06)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.2.0...v4.3.0)

### Added

- Add EnableAgentGitMirrorsExperiment parameter [#555](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/555) (@lox)

### Fixed

- Remove temporary packer key [#551](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/551) (@lox)

### Changed

- Updated experimental lambda-based auto-scaler, respect ScaleDownPeriod [#559](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/559) (@lox)
- Bump agent to 3.10.3 [#558](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/558) (@lox)
- Install pigz for parallel decompression in docker pull [#560](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/560) (@lox)
- Use spawn vs multiple systemd units [#552](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/552) (@lox)
- Write cloudwatch metrics from lambda scaler [#541](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/541) (@lox)
- Bump docker-login, ecr and secrets plugins to latest [#550](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/550) (@lox)
- Bump lifecycled to v3.0.2 [#548](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/548) (@lox)
- Restart agent on SIGPIPE (journald restart) [#545](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/545) (@lox)
- Set the priority of the agent to its instance integer [#539](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/539) (@tduffield)

## [v4.2.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.2.0) (2019-02-25)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.1.0...v4.2.0)

### Added

- Add an experimental lambda scaler [#529](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/529) (@lox)
- Add helpers to Makefile for building packer image [#535](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/535) (@tduffield)
- Allow users to configure the root block device [#534](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/534) (@tduffield)

### Fixed

- Fix typo in CF setting [#537](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/537) (@tduffield)
- Make sure we reload the systemd unit files [#533](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/533) (@tduffield)

## [v4.1.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.1.0) (2019-02-11)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.4...v4.1.0)

### Changed

- Bump docker to 18.09.2 to fix CVE-2019-5736 [#532](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/532) (@lox)
- Fix typo in docker experimental config [#528](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/528) (@lox)
- Allow users to specify additional sudo permissions [#527](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/527) (@tduffield)
- Add new "TerminateInstanceAfterJob" configuration [#523](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/523) (@tduffield)
- Add Buildkite Org to Cloudwatch Metrics as a Dimension to support multiple orgs per AWS account [#510](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/510) (@lox)

## [v4.0.4](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.4) (2019-01-29)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.3...v4.0.4)

### Fixed

- Fix bug where lifecycled logs aren't flushed to cloudwatch logs [#524](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/524) (@lox)
- Prevent systemd from killing agent process group [#521](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/521) (@lox)

### Changed

- Expose AgentLifecycleTopic for programatic scaling [#522](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/522) (@tduffield)

## [v4.0.3](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.3) (2019-01-18)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.2...v4.0.3)

### Changed

- Bump docker to 18.09.1 [#516](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/516) (@lox)
- Bump agent to 3.8.2 [#514](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/514) (@lox)
- Tunable knob for ASG Cooldown period [#495](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/495) (@prateek)

## [v4.0.2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.2) (2018-12-20)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.1...v4.0.2)

### Fixed

- Set a region for awslogsd [#508](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/508) (@dgarbus)
- Fix bug where lifecycled didn't pick up handler script [#507](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/507) (@lox)

### Changed

- Add a EnableDockerExperimental param [#506](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/506) (@lox)
- Bump docker to 18.09.0 [#505](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/505) (@lox)

## [v4.0.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.1) (2018-11-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.0...v4.0.1)

### Fixed

- Show correct stack version in log output [#503](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/503) (@lox)
- Remove duplicate AssociatePublicIpAddress

## [v4.0.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.0) (2018-11-28)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.0-rc3...v4.0.0)

No changes from v4.0.0-rc3.

## [v4.0.0-rc3](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.0-rc3) (2018-11-05)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.0-rc2...v4.0.0-rc3)

### Changed

- Use rsyslogd+awslogs for logs [#498](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/498) (@lox)
- Remove the dash in description to be consistent with v3 [#499](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/499) (@lox)
- Goss specs [#497](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/497) (@lox)
- Bump lifecycled to v3.0.0 [#496](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/496) (@lox)
- Support timestamp-lines [#494](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/494) (@raylu)
- Add docs for using the bootstrap script [#493](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/493) (@toolmantim)
- Start logging daemons as soon as possile during bootstrap [#492](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/492) (@zsims)
- Merge template files into a single file [#487](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/487) (@lox)
- Move AMI copy into a dedicated step [#486](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/486) (@lox)
- Update AMI to latest packages [#480](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/480) (@lox)

## [v4.0.0-rc2](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.0-rc2) (2018-09-04)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v4.0.0-rc1...v4.0.0-rc2)

### Added

- Install Git LFS [#468](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/468) (@lox)

### Changed

- Update to the very latest aws-cli [#478](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/478) (@lox)
- Bump lifecycled to 2.0.2 [#475](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/475) (@lox)
- Default BuildkiteAgentRelease to stable [#474](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/474) (@lox)
- Added InstanceCreationTimeout as parameter [#476](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/476) (@RexChenjq)
- Update README.md to reflect Amazon Linux 2[#470](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/470) (@alexjurkiewicz)
- Clean up docker login hooks [#466](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/466) (@lox)
- Rename the log group name we are using for elastic-stack.log file so we are consistent [#463](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/463) (@arturopie)
- Update to latest Amazon Linux 2 LTS [#462](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/462) (@lox)

## [v4.0.0-rc1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v4.0.0-rc1) (2018-07-18)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.2.1...v4.0.0-rc1)

### Changed

- Use Amazon Linux 2 as base AMI [#363](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/363) (@lox)
- Bump docker-login and ecr plugin to latest [#454](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/454) (@lox)
- Bump docker to 18.03.1-ce and docker-compose to 1.22.0 [#455](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/455) (@lox)
- Support attaching multiple policies via the parameter [#446](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/446) (@zsims)
- Make KeyName optional [#444](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/444) (@zsims)
- Provide InstanceRoleName as Output [#438](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/438) (@lox)

## [v3.3.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.3.1) (2018-09-13)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.3.0...v3.3.1)

### Fixed

- Bump lifecycled to v2.1.1 [#488](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/488) (@lox)

## [v3.3.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.3.0) (2018-09-04)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.2.1...v3.3.0)

### Changed

- Bump Amazon Linux to 2018.03 [#471](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/471) (@lox)
- Bump docker to 18.03.1-ce and docker-compose to 1.22.0 [#455](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/455) (@lox)
- Support attaching multiple policies via the parameter [#446](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/446) (@zsims)

### Fixed

- Set correct variable to pass to upstream ecr plugin [#453](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/453) (@bshelton229)
- Use exit instead of return in bk-check-disk-space.sh script [#440](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/440) (@arturopie)
- Move cleanup cron jobs to run hourly [#429](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/429) (@arturopie)

## [v3.2.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.2.1) (2018-05-24)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.2.0...v3.2.1)

### Changed

- Support enabling agent experiments [#423](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/423) (@lox)
- Use the docker directory to check for disk space [#418](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/418) (@arturopie)
- Set InstanceRoleName as stack template output [#421](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/421) (@dblandin)

## [v3.2.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.2.0) (2018-05-17)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.1.1...v3.2.0)

### Changed

- Updated stable agent to buildkite-agent v3.1.2
- Default EnableDockerUserNamespaceRemap to true [#417](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/417) (@lox)
- Bump the minimum inodes to 250K to allow for big docker images [#416](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/416) (@lox)
- Update to the new secrets hooks repo URL [#414](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/414) (@toolmantim)

## [v3.1.1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.1.1) (2018-05-02)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.1.0...v3.1.1)

### Changed

- Updated stable agent to buildkite-agent v3.1.1
- Bump docker to 18.03.0-ce and docker-compose to 1.21.1 [#411](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/411) (@lox)

## [v3.1.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.1.0) (2018-04-30)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.0.0...v3.1.0)

### Changed

- Allow userns remapping to be disabled [#410](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/410) (@lox)
- Update lifecycled to 2.0.1 [#407](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/407) (@lox)
- Fix cfn stack instance profile name [#395](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/395) (@chandanadesilva)

## [v3.0.0](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.0.0) (2018-04-18)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v3.0.0-rc1...v3.0.0)

## [v3.0.0-rc1](https://github.com/buildkite/elastic-ci-stack-for-aws/tree/v3.0.0-rc1) (2018-04-18)

[Full Changelog](https://github.com/buildkite/elastic-ci-stack-for-aws/compare/v2.3.5...v3.0.0-rc1)

### Changed

- Use new Metrics API, drop requirement for org-slug and api-token [#405](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/405) (@lox)
- Bump Lifecycled to v2.0.0 [#404](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/404) (@lox)
- Add support for billing tags [#398](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/398) (@tduffield)
- Drop support for buildkite-agent v2, stable is 3.0.0 [#400](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/400) (@lox)
- Don't blow up when no plugins are enabled [#394](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/394) (@haines)
- Fail install if docker hasn't started [#387](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/387) (@lox)
- Update docker to stable 17.12.1-ce [#391](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/391) (@lox)

## v2.3.5 - 2018-02-26

### Changed

- Make EnableDockerUserNamespaceRemap the new default [\#378](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/378)
- Docker 17.12.1-ce-rc2 (Related to [\#377](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/377))

## v2.3.4 - 2018-02-13

### Fixed

- Configure docker before it starts to avoid corruption [\#377](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/377)

### Added

- Show elastic stack logs in Instance Terminal for easier debugging
- Collect cron output in elastic-stack.log
- Check (and free) diskspace before builds

## v2.3.3 - 2018-01-11

### Fixed

- Amazon Linux 2017.09.1 (to mitigate Meltdown/Spectre)
- Docker 17.12.0-ce and Compose 1.18.0

## v2.3.2 - 2018-01-07

### Fixed

- Bump metrics lambda version to v2.0.2
- Bump ECR plugin to 1.1.3

## v2.3.1 - 2017-12-23

### Fixed

- Updated to latest buildkite-metrics lambda version (v2.0.0) that respects rate limiting headers [\#357](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/357)
- Added a new parameter for adding extra buildkite-agent tags/metadata [\#359](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/340)

## v2.3.0 - 2017-10-20

### Fixed

- Autoscaling is suspended when lifecycled crashes [\#344](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/344)
- Optimize the permissions check script to only fix the current pipeline’s build dir [\#340](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/340) (@toolmantim)

### Changed

- CloudWatch Logs namespaced [\#342](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/342)
- Docker 17.09.0-ce [\#350](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/350) (@lox)
- Buildkite Agent v2.6.6 and v3.0.0-beta34

### Added

- Optionally run docker as buildkite agent with userns-remap [\#341](https://github.com/buildkite/elastic-ci-stack-for-aws/pull/341) (@lox)

## 2.2.0-rc3 - 2017-08-12

### Changed

- Bump buildkite-metrics to v1.5.0 (retry on error)
- Replace shudder with new lifecycled that supports spot notifications

## 2.2.0-rc2 - 2017-06-26

### Changed

- Re-added deprecated DOCKER_HUB_USER variables

## 2.2.0-rc1 - 2017-07-18

### Changed

- Move ecr, secrets and docker-login to plugins
- Add a signature llama to the environment hook
- Show stack version in the environment hook
- Move pipeline to yaml, json version is deprecated
- Use Shudder tool to handle autoscaling events and spot notifications
- Docker 17.06.0-ce

### Removed

- Remove deprecated DOCKER_HUB_USER variables

## 2.1.4 - 2017-06-28

### Changed

- Buildkite Agents v3.0.0-beta28
- Edge agent version is downloaded when instances boot rather than baked in AMI
- Added SECRETS_PLUGIN_ENABLED to allow secrets downloading to be disabled

## 2.1.3 - 2017-06-20

### Changed

- Updated to latest Amazon Linux 2017.03.1 (see security advisory AWS-2017-007)
- Updated docker-compose to 1.14.0

## 2.1.2 - 2017-06-16

### Fixed

- Using an env secrets bucket hook caused builds to fail with an undefined variable error

## 2.1.1 - 2017-06-12

### Changed

- 🐳 Docker-Compose 1.14.0-r2 (with support for cache_from directive)
- Buildkite Agents v2.6.3 and v3.0.0-beta27
- Agent version defaults to beta rather than stable

### Fixed

- Using git-credentials was broken (#290)
- Managed secrets bucket failed to create (#282)

## 2.1.0 - 2017-05-12

### Added

- A secrets bucket is created automatically if left blank
- Git over HTTPS is supported via a git-credentials file
- A customisable ScaleDownPeriod parameter is available to prevent rapid scale downs

### Changed

🐳 Docker 17.05.0-ce and Docker-Compose 1.13.0

- Buildkite Agents v2.6.3 and v3.0.0-beta23
- Latest aws-cli
- Autoscaling group is replaced on update, for smoother updates in large groups

### Fixed

- Fixed a bug where the stack would scale up faster than instances were launching

## 2.0.2 - 2017-04-11

### Fixed

- 🕷 Avoid restarting docker whilst it's initializing to try and avoid corrupting it (#236)

## 2.0.1 - 2017-04-04

### Added

- 🆙 Includes new Buildkite Agent v2.5.1 (stable) and v3.0-beta.19 (beta)

### Fixed

- ⏰ Increase the polling duration for scale down events to prevent hitting api limits (#263)

## 2.0.0 - 2017-03-28

### Added

- Docker 17.03.0-ce and Docker-Compose 1.11.2
- Metrics are collected by a Lambda function, so no more metrics sub-stack 🎉
- Secrets bucket uses KMS-backed SSE by default
- Support authenticated S3 paths for BootstrapScriptUrl and AuthorizedUsersUrl
- New regions (US Ohio)
- ECRAccessPolicy parameter for easy Amazon ECR configuration
- Fixed size stacks are possible, and don't create auto-scaling resources
- Added version number to stack description and agent metadata
- Optionally non-public agent instances

### Fixed

- Improved scale-up/scale-down logic
- Cloudwatch logs are sent to correct region
- Fixed size stacks are support
- Correct release names for beta and edge agent
- Better error handling for when fetching env or private-key fails
- Regions that require v4 signatures are better handled
- Working docker-gc script
- Autoscaling is suspended during stack updates
- Breaking changes

### Changed

- Initialization logs have moved to /var/log/elastic-stack.log

### Removed

- ManagedPolicyARNs has been removed, a singular version exists now: ManagedPolicyARN

## 1.1.1 - 2016-09-19

### Fixed

- 👭 If you run multiple agents per instance, chmod during build environment setup no longer clashes (#143)
- 🔐 The AWS_ECR_LOGIN_REGISTRY_IDS option has been fixed, so it now calls aws ecr get-login --registry-ids correctly (#141)

## 1.1.0 - 2016-09-09

- ### Added

- 📡 Buildkite Agent has been updated to the latest builds
- 🐳 Docker has been upgraded to 1.12.1
- 🐳 Docker Compose has been upgraded to 1.8.0
- 🔒 Can now add a custom managed policy ARN to apply to instances to add extra permissions to agents
- 📦 You can now specify a BootstrapScriptUrl to a bash script in an S3 bucket for performing your own setup and install tasks on agent machine boot
- 🔑 Added support for a single SSH key at the root of the secrets bucket (and SSH keys have been renamed)
- 🐳 Added support for logging into any Docker registry, and built-in support for logging into AWS ECR (N.B. the docker login environment variables have been - renamed)
- 📄 Docker, cloud-init and CloudFormation logs are sent to CloudWatch logs
- 📛 Instances now have nicer names
- ⚡ Updating stack parameters now triggers instances to update, no need for deleting and recreating the stack

### Fixed

- 🚥 The "queue" parameter is now "default" by default, to make it easier and less confusing to get started. Make sure to update it to "elastic" if you want to continue using that queue name.
- 🐳 Jobs sometimes starting before Docker had started has been fixed
- ⏰ Rolling upgrades and stack updates are now more reliable, no longer should you get stack timeouts

## 1.0.0 - 2016-07-28

### Added

- Initial release! 🎂🎉
