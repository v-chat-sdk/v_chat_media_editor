# V Chat Media Editor

A Flutter package for previewing attachments, drawing on images, cropping
supported images, generating video thumbnails, and returning typed media
metadata before upload.

## Features

- Preview path-, byte-, asset-, and URL-based media.
- Draw text, shapes, and freehand annotations on local images.
- Crop local images on Android and iOS.
- Generate thumbnails and read durations for local videos.
- Return image, video, and generic-file results through one typed API.

## Requirements

- Flutter 3.50 or newer and Dart 3.14 through Dart 3.x for this checkout
- iOS 16.0 or newer
- macOS 13.0 or newer

The editor uses Flutter’s standalone Material and Cupertino libraries. If your
app uses a Material host, import `package:material_ui/material_ui.dart` for
`MaterialApp`, themes, and routes. See the [Flutter design migration guide](
https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).

## Installation

```yaml
dependencies:
  v_chat_media_editor: ^5.0.0
  v_platform: ^4.0.0
```

`v_platform` provides the `VPlatformFile` objects accepted by the editor.
See the [changelog](CHANGELOG.md) for the Flutter 3.50 migration.

## Usage

```dart
import 'package:material_ui/material_ui.dart';
import 'package:v_chat_media_editor/v_chat_media_editor.dart';

final result = await Navigator.of(context).push<List<VBaseMediaRes>>(
  MaterialPageRoute(
    builder: (_) => VMediaEditorView(
      files: selectedFiles,
      config: const VMediaEditorConfig(
        imageQuality: 75,
        startCompressAt: 1_500_000,
      ),
    ),
  ),
);

for (final media in result ?? const <VBaseMediaRes>[]) {
  switch (media) {
    case VMediaImageRes image:
      debugPrint('${image.data.width} × ${image.data.height}');
    case VMediaVideoRes video:
      debugPrint(video.data.durationFormat);
    case VMediaFileRes file:
      debugPrint(file.data.name);
  }
}
```

See [`example/`](example/) for multi-file selection and a complete result UI.

## Configuration

| Option | Default | Purpose |
| --- | ---: | --- |
| `imageQuality` | `50` | Image-compression and thumbnail quality (`0`–`100`). |
| `startCompressAt` | `1,500,000` | Compression threshold in bytes. |
| `destVideoThumbFile` | `null` | Optional output path for generated thumbnails. |
| `maxVideoSizeMb` | `100` | Reserved for future video-compression validation. |

Unsupported editing actions are disabled where possible. Image drawing is
currently disabled on web, while cropping is limited to Android and iOS.
Video playback availability follows the platforms supported by `video_player`.
Linux supports selection, image/file previews, and typed result generation;
native video playback and image editing depend on the installed plugins.
The native drawing screen supplies a local compatibility scope for Flutter
Painter’s legacy text field so text annotations work in a standalone Material
app.

## Development

```sh
flutter pub get --no-example
dart fix --apply
dart format .
flutter analyze
flutter test
```

Keep the local `v_platform` checkout beside this package to develop the
migration with the workspace override. See the [example guide](example/README.md)
for running the demo.

Report issues in the [GitHub issue tracker](https://github.com/v-chat-sdk/v_chat_media_editor/issues).
