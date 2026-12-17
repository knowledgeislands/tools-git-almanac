# Release Git Almanac

Use this guide after completing the [definition of done](definition-of-done.md).

Apply the `ki-repo-tools` release-readiness checklist for shared candidate, changelog, documentation, immutability and downstream requirements, and `ki-git` for commit and publication authority. This guide supplies Almanac's version sources, artifact and publication procedure.

## When to release

Release timing follows the `ki-repo-tools` [release-on-demand policy](https://github.com/knowledgeislands/ki-agent-backpack/blob/main/skills/repository/ki-repo-tools/references/standards-release-readiness.md#release-on-demand): hold releases by default and do not release after each change, and close delivered work without waiting for a release. The steps below apply only once a release is due under that policy.

## Prepare the version

1. Set the exact release version in `package.json`, the manual heading, and version tests.
2. Run the complete gate from the [definition of done](definition-of-done.md).
3. Prepare the reviewed release commit before creating its tag.

## Publish the immutable asset

Publish by creating and pushing the candidate's `vX.Y.Z` tag. The tag-triggered release workflow:

1. rejects a malformed tag or package-version mismatch before installing dependencies, testing or building;
2. reruns the architecture, coverage, build, and manual gates;
3. builds the platform-independent Node executable;
4. packages the executable and manual as `git-almanac-vX.Y.Z.tar.gz`;
5. publishes `SHA256SUMS`; and
6. creates the GitHub release.

The exact-version installer accepts `GIT_ALMANAC_INSTALL_DIR` and `GIT_ALMANAC_MAN_INSTALL_DIR` for the disposable executable and manual destinations required by the shared release checklist.

## Complete downstream distribution

The downstream handoff identifies `knowledgeislands/homebrew-tap`, `Formula/git-almanac.rb`, the exact released tag, the `git-almanac-vX.Y.Z.tar.gz` asset URL and checksum, its Node runtime dependency, and the `/projects/git-almanac/` and `/install/git-almanac` website routes. Follow the shared checklist through the actual formula and consumer outcome.

The Release workflow builds and publishes on GitHub Actions with the built-in `GITHUB_TOKEN` only. Once the release is published, run the tools-ki post-release script locally from a `tools-ki` checkout, as the [tools-ki releasing guide](https://github.com/knowledgeislands/tools-ki/blob/main/docs/guides/developer/releasing.md) describes. Run as Kris with `gh`, it updates `Formula/git-almanac.rb` in `knowledgeislands/homebrew-tap` to the exact release and advances the website's tool registry. After a `ki` release the same script also bumps the `.github/ki-version` pins across the estate, this repository's included. No GitHub App token or cross-repository dispatch is involved.

## Recover from a failed release

Correct the source on `main`, update the package, manual heading and version tests for the next patch, then repeat this procedure under the shared release-recovery policy.
