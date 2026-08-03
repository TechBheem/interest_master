import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LocalizedPdfPageRenderer {
  const LocalizedPdfPageRenderer._();

  static Future<Uint8List> render({
    required String languageCode,
    required String title,
    required String subtitle,
    required String body,
  }) async {
    const double pageWidth = 1240;
    const double pageHeight = 1754;
    const double left = 72;
    const double right = 72;

    final String fontFamily = switch (languageCode) {
      'te' => 'NotoSansTelugu',
      'hi' => 'NotoSansDevanagari',
      'mr' => 'NotoSansDevanagari',
      'ml' => 'NotoSansMalayalam',
      'or' => 'NotoSansOriya',
      'de' => 'NotoSans',
      'kn' => 'NotoSansKannada',
      'ta' => 'NotoSansTamil',
      'bn' => 'NotoSansBengali',
      'gu' => 'NotoSansGujarati',
      _ => 'NotoSans',
    };

    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(
      recorder,
      const Rect.fromLTWH(0, 0, pageWidth, pageHeight),
    );

    canvas.drawRect(
      const Rect.fromLTWH(0, 0, pageWidth, pageHeight),
      Paint()..color = Colors.white,
    );

    final ByteData logoData = await rootBundle.load(
      'assets/images/interest_master_logo.png',
    );

    final ui.Codec logoCodec = await ui.instantiateImageCodec(
      logoData.buffer.asUint8List(),
      targetWidth: 120,
      targetHeight: 120,
    );

    final ui.FrameInfo logoFrame = await logoCodec.getNextFrame();
    final ui.Image logo = logoFrame.image;

    paintImage(
      canvas: canvas,
      rect: const Rect.fromLTWH(left, 72, 120, 120),
      image: logo,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );

    _drawText(
      canvas: canvas,
      text: title,
      offset: const Offset(left + 150, 80),
      maxWidth: pageWidth - left - right - 150,
      fontFamily: fontFamily,
      fontSize: 42,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    );

    _drawText(
      canvas: canvas,
      text: subtitle,
      offset: const Offset(left + 150, 140),
      maxWidth: pageWidth - left - right - 150,
      fontFamily: 'NotoSans',
      fontSize: 23,
      color: Colors.grey.shade700,
    );

    canvas.drawLine(
      const Offset(left, 235),
      const Offset(pageWidth - right, 235),
      Paint()
        ..color = Colors.black
        ..strokeWidth = 2,
    );

    _drawText(
      canvas: canvas,
      text: body,
      offset: const Offset(left, 285),
      maxWidth: pageWidth - left - right,
      fontFamily: fontFamily,
      fontSize: 24,
      height: 1.65,
      color: Colors.black,
    );

    final ui.Picture picture = recorder.endRecording();
    final ui.Image renderedPage = await picture.toImage(
      pageWidth.toInt(),
      pageHeight.toInt(),
    );

    final ByteData? pngData = await renderedPage.toByteData(
      format: ui.ImageByteFormat.png,
    );

    logo.dispose();
    renderedPage.dispose();

    if (pngData == null) {
      throw StateError('Unable to render the localized PDF page.');
    }

    return pngData.buffer.asUint8List();
  }

  static void _drawText({
    required Canvas canvas,
    required String text,
    required Offset offset,
    required double maxWidth,
    required String fontFamily,
    required double fontSize,
    required Color color,
    FontWeight fontWeight = FontWeight.normal,
    double height = 1.3,
  }) {
    final TextPainter painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: fontFamily,
          fontSize: fontSize,
          fontWeight: fontWeight,
          height: height,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
    )..layout(maxWidth: maxWidth);

    painter.paint(canvas, offset);
  }
}
