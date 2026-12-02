## 5.0.0 - 2026-12-02

- Require `v_platform ^4.0.0` from pub.dev.

- Require Flutter 3.50 or newer and Dart 3.14 through Dart 3.x.
- Move the editor screens and example host to standalone `material_ui` and `cupertino_ui`.
- Update video controls to Chewie 1.18.1, image previews to Cached Network Image 4.1.1, native cropping to Image Cropper 14.0.0, and file selection in the example to File Picker 13.4.1.
- Expose the text annotation tool in the drawing toolbar. Give Flutter Painter’s legacy text editor its own Material compatibility scope inside the migrated editor.

## 4.0.1 - 2026-11-04

- Correct the installation example to require v_platform ^3.0.0, matching the package dependency.

## 4.0.0 - 2026-11-04

- Require Flutter >=3.47.0 and Dart >=3.13.0 <4.0.0 for this SDK update.
- Refresh package and example dependency constraints to current stable releases as of 2026-11-04, subject to documented upstream compatibility constraints.
- Validate with Flutter 3.47.8 / Dart 3.13.7 using fix, format, static analysis, and package/example tests.
- Upgrade thumbnails to fc_native_video_thumbnail 4.0.0, image_cropper to 13.0.0, and Chewie to 1.17.4.
- Raise the bundled Apple example minimums to iOS 16 / macOS 13 for thumbnail generation.

## 3.0.1

- Document the public API and enforce documentation coverage with
  `public_member_api_docs`.
- Declare Linux support for media selection, previews, and result generation;
  platform-specific editing and video playback remain capability-dependent.
- Keep the mobile image cropper out of Web/WASM builds through conditional
  platform implementations.

## 3.0.0

- Require Flutter 3.44 and Dart 3.12.
- Migrate from the discontinued `flutter_painter_v2` package to
  `flutter_painter`.
- Upgrade `v_platform` to `2.2.0` for safer source validation, URL handling,
  and native/web file access.
- Upgrade direct dependencies and remove unused package dependencies.
- Fix crop cancellation, image compression quality, thumbnail destinations,
  controller disposal, empty input, and async widget lifecycle handling.
- Export media metadata models and return immutable result lists.
- Replace the generated counter example and placeholder test with package usage
  and regression coverage.

## 2.2.0

- Support Flutter 3.27.

## 2.0.0

- Support Flutter 3.22.

## 1.2.1

- Upgrade dependencies.

## 1.0.0

- Support Dart 3.

## 0.4.0

- Add localization support.

## 0.3.0

- Add web support.

## 0.0.4

- Update `v_chat_utils` to 0.0.4.

## 0.0.3

- Update `v_chat_utils` to 0.0.3.

## 0.0.1

- Initial release.
