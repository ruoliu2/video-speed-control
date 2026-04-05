# Video Speed Control

Safari and Chromium extension for adjusting HTML5 video playback speed from a toolbar popup.

## License

This project is licensed under the MIT License.

## Source Layout

- Root files are the canonical extension source.
- `safari/` is generated packaging output from Apple's Safari Web Extension converter.

## Open Source Recommendation

If you publish this repository, publish the root project.
Do not treat `safari/` as the primary source of truth.

## Safari Distribution

Safari extensions are shipped inside a macOS app.
Users download and open the app, then enable the extension in Safari.

### Public release options

1. Best user experience: Mac App Store.
2. Good direct download experience: signed and notarized macOS app.
3. Testing only: unsigned app zip.

## Build Safari App

Requirements:

- macOS
- Xcode installed at `/Applications/Xcode.app`

Run:

```sh
./scripts/build-safari.sh
```

That script will:

1. Regenerate the Safari wrapper project from the root WebExtension source.
2. Stage only the extension source files so generated folders are not bundled.
3. Build the macOS app target.
4. Create a distributable zip in `dist/`.

## Install Unsigned Build

1. Download the zip from `dist/`.
2. Unzip it.
3. Open `Video Speed Control.app`.
4. In Safari, go to `Settings > Extensions`.
5. Enable `Video Speed Control`.

If Gatekeeper blocks the app, users can right-click the app in Finder and choose `Open`.

## Recommended Next Step For Real Public Distribution

Get an Apple Developer account, then sign and notarize the generated app before publishing releases.

## GitHub Releases

This repo includes a GitHub Actions workflow at [.github/workflows/build-safari.yml](/Users/ruo/Downloads/video-speed-control/.github/workflows/build-safari.yml) that builds the unsigned Safari package on macOS.

- Push a tag like `v0.1.5` to build and attach the zip to a GitHub release.
- Or run the workflow manually from GitHub Actions.

For a fuller distribution checklist, see [RELEASE.md](/Users/ruo/Downloads/video-speed-control/RELEASE.md).
