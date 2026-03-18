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

    // 최소/최대 가격 및 거래량 계산
    final minPrice = data.map((e) => e.low).reduce((a, b) => a < b ? a : b);
    final maxPrice = data.map((e) => e.high).reduce((a, b) => a > b ? a : b);
    final maxVolume = data
        .map((e) => e.volume ?? 0)
        .reduce((a, b) => a > b ? a : b);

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
    const volumeAreaHeight = 60.0; // 거래량 영역 높이

    final chartWidth = size.width - leftPadding - rightPadding;
    final candleChartHeight =
        size.height - topPadding - bottomPadding - volumeAreaHeight;
    final volumeChartHeight = volumeAreaHeight;

    // 가격을 Y 좌표로 변환 (캔들 영역)
    double priceToY(double price) {
      return size.height -
          bottomPadding -
          volumeAreaHeight -
          (candleChartHeight * (price - minY) / actualRange);
    }

    // 거래량을 Y 좌표로 변환 (거래량 영역)
    double volumeToY(double volume) {
      if (maxVolume == 0) return size.height - bottomPadding;
      return size.height -
          bottomPadding -
          (volumeChartHeight * volume / maxVolume);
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
    final volumePaint = Paint()..color = const Color(0xFF9E9E9E);

    // 배경 - 캔들 영역
    canvas.drawRect(
      Rect.fromLTWH(leftPadding, topPadding, chartWidth, candleChartHeight),
      Paint()..color = Colors.white.withOpacity(0.5),
    );

    // 배경 - 거래량 영역
    canvas.drawRect(
      Rect.fromLTWH(
        leftPadding,
        size.height - bottomPadding - volumeAreaHeight,
        chartWidth,
        volumeAreaHeight,
      ),
      Paint()..color = Colors.grey.withOpacity(0.1),
    );

    // 수평 그리드라인 및 Y축 레이블 (캔들)
    final gridCount = 5;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (int i = 0; i <= gridCount; i++) {
      final fraction = i / gridCount;
      final price = minY + actualRange * fraction;
      final y =
          size.height -
          bottomPadding -
          volumeAreaHeight -
          candleChartHeight * fraction;

      // 그리드라인
      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(size.width - rightPadding, y),
        gridPaint,
      );

      // Y축 레이블 (오른쪽) - 첫 번째는 표시하지 않음
      if (i > 0) {
        textPainter.text = TextSpan(
          text: price.toStringAsFixed(2),
          style: TextStyle(color: textColor, fontSize: 11),
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(size.width - rightPadding + 5, y - textPainter.height / 2),
        );
      }
    }

    // Y축 레이블 - 거래량
    final volumeGridCount = 2;
    for (int i = 1; i <= volumeGridCount; i++) {
      final fraction = i / volumeGridCount;
      final volume = maxVolume * fraction;
      final y = volumeToY(volume);

      textPainter.text = TextSpan(
        text: '${(volume / 1000000).toStringAsFixed(1)}M',
        style: TextStyle(color: textColor, fontSize: 8),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(size.width - rightPadding + 5, y - textPainter.height / 2),
      );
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

    // 캔들과 거래량 영역의 경계선
    canvas.drawLine(
      Offset(leftPadding, size.height - bottomPadding - volumeAreaHeight),
      Offset(
        size.width - rightPadding,
        size.height - bottomPadding - volumeAreaHeight,
      ),
      gridPaint,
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

    // 거래량 바 그리기
    final barWidth = (chartWidth / data.length) * 0.5;

    for (int i = 0; i < data.length; i++) {
      final candle = data[i];
      final volume = candle.volume ?? 0;

      if (volume > 0) {
        final x = indexToX(i);
        final y = volumeToY(volume);
        final barHeight = size.height - bottomPadding - y;

        final rect = Rect.fromLTWH(x - barWidth / 2, y, barWidth, barHeight);

        volumePaint.style = PaintingStyle.fill;
        canvas.drawRect(rect, volumePaint);
      }
    }

    // 캔들 그리기
    final candleWidth = (chartWidth / data.length) * 0.6;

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
