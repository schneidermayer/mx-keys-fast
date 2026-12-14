# MX Gesture

After each change, run `make test`, commit and push to the branch’s remote. Run `make app` after committing. Gracefully quit all MX Gesture instances and wait for them to exit. Replace `~/Applications/MX Gesture.app` with `build/MX Gesture.app`, launch the installed copy and verify it’s running.

## Versions

- Before signing, set the built app’s display version to the latest reachable release tag without `v`, followed by the commit count from `git rev-list --count <tag>..HEAD` (e.g. `1.0-35`).
- For a release, omit the count. Create and push an annotated `v<version>` tag on the release commit. Publish the tagged GitHub Release on `schneidermayer/mx-keys-lite` with the packaged macOS app.
