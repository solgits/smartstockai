import 'package:flutter/material.dart';
import 'candle_data.dart';

/// 거래량 차트를 그리는 CustomPainter
class VolumeChartPainter extends CustomPainter {
  final List<CandleData> data;
  final Color barColor;
  final Color gridColor;
  final Color textColor;

  VolumeChartPainter({
    required this.data,
    required this.barColor,
    required this.gridColor,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // 거래량의 최대값 구하기
    final maxVolume = data
        .map((e) => e.volume ?? 0)
        .reduce((a, b) => a > b ? a : b);

    if (maxVolume == 0) return;

    // 여백 설정
    const leftPadding = 60.0;
    const rightPadding = 50.0;
    const topPadding = 10.0;
    const bottomPadding = 50.0;

    final chartWidth = size.width - leftPadding - rightPadding;
    final chartHeight = size.height - topPadding - bottomPadding;

    // 거래량을 Y 좌표로 변환
    double volumeToY(double volume) {
      return size.height - bottomPadding - (chartHeight * volume / maxVolume);
    }

    // X 좌표 계산
    double indexToX(int index) {
      final candleCount = data.length;
      final spacing = chartWidth / (candleCount + 0.5);
      return leftPadding + spacing + spacing * index;
    }

    // 그리기 도구 설정
    final barPaint = Paint()
      ..color = barColor
      ..strokeWidth = 1.0;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5;

    final axisPaint = Paint()
      ..color = Colors.grey[600]!
      ..strokeWidth = 1.0;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    // Y축 그리기
    canvas.drawLine(
      Offset(leftPadding, topPadding),
      Offset(leftPadding, size.height - bottomPadding),
      axisPaint,
    );

    // 수평 그리드라인 및 Y축 레이블
    final gridCount = 3;
    for (int i = 0; i <= gridCount; i++) {
      final fraction = i / gridCount;
      final volume = maxVolume * fraction;
      final y = volumeToY(volume);

      // 그리드라인
      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(size.width - rightPadding, y),
        gridPaint,
      );

      // Y축 레이블 (거래량 단위: 백만)
      if (i > 0) {
        textPainter.text = TextSpan(
          text: '${(volume / 1000000).toStringAsFixed(1)}M',
          style: TextStyle(color: textColor, fontSize: 8),
        );
        textPainter.layout();
        textPainter.paint(canvas, Offset(5, y - textPainter.height / 2));
      }
    }

    // 거래량 바 그리기
    final barWidth = (chartWidth / data.length) * 0.5;

    for (int i = 0; i < data.length; i++) {
      final candle = data[i];
      final volume = candle.volume ?? 0;

      if (volume == 0) continue;

      final x = indexToX(i);
      final y = volumeToY(volume);
      final barHeight = size.height - bottomPadding - y;

      // 거래량 바
      final rect = Rect.fromLTWH(x - barWidth / 2, y, barWidth, barHeight);

      barPaint.style = PaintingStyle.fill;
      canvas.drawRect(rect, barPaint);
    }

    // X축 레이블 (월) 추가
    final labelInterval = 1;
    for (int i = 0; i < data.length; i += labelInterval) {
      final x = indexToX(i);
      final label = data[i].label ?? i.toString();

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
  }

  @override
  bool shouldRepaint(VolumeChartPainter oldDelegate) =>
      oldDelegate.data != data || oldDelegate.barColor != barColor;
}
