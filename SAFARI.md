# Safari Conversion

This extension is now Safari-compatible at the WebExtension code level.

## Requirements

- Full Xcode installation
- Safari 14 or newer

## Generate the Safari project

Run this from the repository root after Xcode is installed:

```sh
xcrun safari-web-extension-converter . --project-location safari
```

If you want a bundled macOS app wrapper name, use:

```sh
xcrun safari-web-extension-converter . --project-location safari --app-name "Video Speed Control"
```

## Open and run

1. Open the generated Xcode project in `safari/`.
2. Select the macOS app target.
3. Build and run it once.
4. In Safari, enable the extension from Settings > Extensions.

## Notes

- The Chrome Web Store `update_url` was removed because it is not valid for Safari packaging.
- Runtime guards were added for APIs that may be missing in Safari, including `management` and uninstall hooks.
- Playback rate updates now apply to paused videos too, which avoids a common failure mode when the user sets the rate before pressing play.
