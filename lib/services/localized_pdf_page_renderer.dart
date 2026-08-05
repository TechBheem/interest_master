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
    final bool isRtl = languageCode == 'ar';

    final String fontFamily = switch (languageCode) {
      'te' => 'NotoSansTelugu',
      'hi' => 'NotoSansDevanagari',
      'mr' => 'NotoSansDevanagari',
      'ml' => 'NotoSansMalayalam',
      'or' => 'NotoSansOriya',
      'ar' => 'NotoSansArabic',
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

    final double logoLeft = isRtl ? pageWidth - right - 120 : left;

    paintImage(
      canvas: canvas,
      rect: Rect.fromLTWH(logoLeft, 72, 120, 120),
      image: logo,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );

    final double headerTextLeft = isRtl ? left : left + 150;

    final double headerTextWidth = pageWidth - left - right - 150;

    _drawText(
      canvas: canvas,
      text: title,
      offset: Offset(headerTextLeft, 80),
      maxWidth: headerTextWidth,
      fontFamily: fontFamily,
      fontSize: 42,
      fontWeight: FontWeight.w700,
      color: Colors.black,
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      textAlign: isRtl ? TextAlign.right : TextAlign.left,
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
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      textAlign: isRtl ? TextAlign.right : TextAlign.left,
    );

    _drawText(
      canvas: canvas,
      text: subtitle,
      offset: Offset(headerTextLeft, 140),
      maxWidth: headerTextWidth,
      fontFamily: fontFamily,
      fontSize: 23,
      color: Colors.grey.shade700,
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      textAlign: isRtl ? TextAlign.right : TextAlign.left,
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
    TextDirection textDirection = TextDirection.ltr,
    TextAlign textAlign = TextAlign.left,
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
      textDirection: textDirection,
      textAlign: textAlign,
    )..layout(maxWidth: maxWidth);

    final double paintX = textDirection == TextDirection.rtl
        ? offset.dx + maxWidth - painter.width
        : offset.dx;

    painter.paint(canvas, Offset(paintX, offset.dy));
  }
}
