import 'dart:convert';

import 'package:flutter_painter/flutter_painter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:v_chat_media_editor/src/modules/pinter/image_pinter_view.dart';
import 'package:v_platform/v_platform.dart';

void main() {
  testWidgets('adds a text annotation from a standalone Material app', (
    tester,
  ) async {
    final file = VPlatformFile.fromBytes(
      name: 'pixel.png',
      bytes: base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
      ),
    );
    final canvas = find.byType(FlutterPainter);

    // The painter waits for the Flutter engine to decode the image.
    await tester.runAsync(() async {
      await tester.pumpWidget(
        MaterialApp(home: ImagePinterView(platformFileSource: file)),
      );
      final deadline = DateTime.now().add(const Duration(seconds: 3));
      while (canvas.evaluate().isEmpty && DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        await tester.pump();
      }
    });
    expect(canvas, findsOneWidget);

    await tester.tap(find.byTooltip('Add text'));
    await tester.pumpAndSettle();

    final textInput = find.byType(EditableText);
    expect(textInput, findsOneWidget);
    await tester.enterText(textInput, 'Photo note');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    final painter = tester.widget<FlutterPainter>(canvas);
    expect(
      painter.controller.drawables.whereType<TextDrawable>().single.text,
      'Photo note',
    );
    expect(tester.takeException(), isNull);
  });
}
