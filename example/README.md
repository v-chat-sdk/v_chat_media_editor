# V Chat Media Editor Example

Select one or more files, review them in `VMediaEditorView`, and send them back
to the demo to see the typed result and media metadata.

Use Flutter 3.50 or newer and Dart 3.14 through Dart 3.x. The example’s app
and theme use standalone `material_ui`. Keep the local `v_platform` checkout
beside `v_chat_media_editor` for workspace dependency resolution.

```sh
flutter pub get
flutter test
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8765
```

In the browser, select a local image or file, then send it from the editor to
check the result. The web example supports attachment previews and result
metadata. Run on Android or iOS to exercise cropping, or on a supported native
target to exercise drawing. The Apple example runners require iOS 16 or macOS
13 or newer.
