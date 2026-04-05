# Release Guide

## What Users Download

Safari extensions are distributed inside a macOS app.
For this project, the release artifact is:

- `Video Speed Control-macOS-unsigned.zip`

Users unzip the app, open it, and then enable the extension in Safari.

## Unsigned Release

Use this for testing or informal distribution only.

1. Run:

```sh
./scripts/build-safari.sh
```

2. Upload the zip from `dist/` to your GitHub release.
3. Tell users to right-click the app and choose `Open` if Gatekeeper blocks it.

## Signed And Notarized Release

Use this for public distribution outside the Mac App Store.

Requirements:

- Apple Developer membership
- Developer ID Application certificate
- App-specific notarization credentials

High-level flow:

1. Build the app with a real signing identity instead of ad hoc signing.
2. Create a zip or dmg.
3. Submit the artifact for notarization with Apple's notarization service.
4. Staple the notarization ticket to the final app or dmg.
5. Upload that notarized artifact to GitHub Releases.

## Mac App Store Release

Use this if you want the easiest install path for nontechnical users.

High-level flow:

1. Open the generated Safari Xcode project.
2. Configure App Store signing and identifiers in Xcode.
3. Archive the app.
4. Submit through App Store Connect.

## Recommended Strategy

- Open source the root repo.
- Publish unsigned GitHub release artifacts at first.
- Move to signed and notarized direct downloads once you have an Apple Developer account.
- Use the Mac App Store only if you want the cleanest end-user install and update flow.
