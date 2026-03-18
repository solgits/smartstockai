import 'package:flutter/material.dart';
import 'candle_data.dart';

/// 캔들 차트를 그리는 CustomPainter
class CandleChartPainter extends CustomPainter {
  final List<CandleData> data;
  final Color upColor;
  final Color downColor;
  final Color gridColor;
  final Color axisColor;
  final Color textColor;

  CandleChartPainter({
    required this.data,
    required this.upColor,
    required this.downColor,
    required this.gridColor,
    required this.axisColor,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // 최소/최대 가격 계산
    final minPrice = data.map((e) => e.low).reduce((a, b) => a < b ? a : b);
    final maxPrice = data.map((e) => e.high).reduce((a, b) => a > b ? a : b);

    final priceRange = maxPrice - minPrice;
    final yMargin = priceRange * 0.15;
    final minY = minPrice - yMargin;
    final maxY = maxPrice + yMargin;
    final actualRange = maxY - minY;

    // 여백 설정
    const leftPadding = 60.0;
    const rightPadding = 50.0;
    const topPadding = 20.0;
    const bottomPadding = 70.0;

    final chartWidth = size.width - leftPadding - rightPadding;
    final chartHeight = size.height - topPadding - bottomPadding;

    // 가격을 Y 좌표로 변환
    double priceToY(double price) {
      return size.height -
          bottomPadding -
          (chartHeight * (price - minY) / actualRange);
    }

    // X 좌표 계산
    double indexToX(int index) {
      // 모든 캔들이 차트 범위 안에 들어오도록 계산
      final candleCount = data.length;
      final spacing = chartWidth / (candleCount + 0.5);
      return leftPadding + spacing + spacing * index;
    }

    // 그리기 도구 설정
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5;

    final axisPaint = Paint()
      ..color = axisColor
      ..strokeWidth = 1.5;

    final candlePaint = Paint();
    final wickPaint = Paint()..strokeWidth = 1.0;

    // 배경
    canvas.drawRect(
      Rect.fromLTWH(leftPadding, topPadding, chartWidth, chartHeight),
      Paint()..color = Colors.white.withOpacity(0.5),
    );

    // 수평 그리드라인 및 Y축 레이블
    final gridCount = 5;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (int i = 0; i <= gridCount; i++) {
      final fraction = i / gridCount;
      final price = minY + actualRange * fraction;
      final y = size.height - bottomPadding - chartHeight * fraction;

      // 그리드라인
      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(size.width - rightPadding, y),
        gridPaint,
      );

      // Y축 레이블
      textPainter.text = TextSpan(
        text: price.toStringAsFixed(2),
        style: TextStyle(color: textColor, fontSize: 11),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(5, y - textPainter.height / 2));
    }

    // 축 선 그리기
    canvas.drawLine(
      Offset(leftPadding, topPadding),
      Offset(leftPadding, size.height - bottomPadding),
      axisPaint,
    );
    canvas.drawLine(
      Offset(leftPadding, size.height - bottomPadding),
      Offset(size.width - rightPadding, size.height - bottomPadding),
      axisPaint,
    );

    // X축 레이블 및 수직 그리드라인
    final labelInterval = 1; // 모든 월을 표시
    for (int i = 0; i < data.length; i += labelInterval) {
      final x = indexToX(i);
      final label = data[i].label ?? i.toString();

      // 수직 그리드라인
      canvas.drawLine(
        Offset(x, topPadding),
        Offset(x, size.height - bottomPadding),
        gridPaint,
      );

      // X축 레이블
      textPainter.text = TextSpan(
        text: label,
        style: TextStyle(color: textColor, fontSize: 9),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, size.height - bottomPadding + 8),
      );
    }

    // 캔들 그리기
    final candleWidth = (chartWidth / data.length) * 0.6;
    final padding = (chartWidth / data.length) * 0.2;

    for (int i = 0; i < data.length; i++) {
      final candle = data[i];
      final x = indexToX(i);

      // 심지 (Wick) 그리기
      final wickColor = candle.isUpper ? upColor : downColor;
      wickPaint.color = wickColor;

      final wickTop = priceToY(candle.high);
      final wickBottom = priceToY(candle.low);

      canvas.drawLine(Offset(x, wickTop), Offset(x, wickBottom), wickPaint);

      // 몸통 (Body) 그리기
      final bodyTop = priceToY(candle.bodyTop);
      final bodyBottom = priceToY(candle.bodyBottom);

      candlePaint.color = candle.isUpper ? upColor : downColor;

      final rect = Rect.fromLTWH(
        x - candleWidth / 2,
        bodyTop,
        candleWidth,
        (bodyBottom - bodyTop).abs(),
      );

      if (candle.isUpper) {
        // 상승: 채워진 사각형
        candlePaint.style = PaintingStyle.fill;
        canvas.drawRect(rect, candlePaint);
      } else {
        // 하락: 파란색으로 채워진 사각형
        candlePaint.style = PaintingStyle.fill;
        canvas.drawRect(rect, candlePaint);
      }
    }
  }

  @override
  bool shouldRepaint(CandleChartPainter oldDelegate) =>
      oldDelegate.data != data ||
      oldDelegate.upColor != upColor ||
      oldDelegate.downColor != downColor;
}
