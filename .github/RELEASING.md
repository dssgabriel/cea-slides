# Releasing CEAnema

1. From an up-to-date checkout of `main`, run `python3 .github/scripts/release.py VERSION` with the new version number, without the leading `v`.
2. Review the changed files, run `python3 .github/scripts/release.py --check` and merge the version bump after CI passes.
3. Create and push a signed `vVERSION` tag on the merged commit.
4. Wait for the **Release** workflow to create a draft on GitHub.
5. Review the generated notes, add migration instructions where needed and confirm both `ceanema-VERSION.zip` and `ceanema-skill-VERSION.zip` are attached before publishing.

The tag must match the version in `typst.toml`.
The workflow checks the manual, runs the visual tests and installs the theme archive on Linux, macOS and Windows.
It leaves publication to the maintainer.
