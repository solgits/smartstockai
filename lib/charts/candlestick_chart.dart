import 'package:flutter/material.dart';
import 'candle_data.dart';
import 'chart_painter.dart';

/// 캔들 차트 위젯
class CandlestickChart extends StatefulWidget {
  /// 캔들 데이터 리스트
  final List<CandleData> data;

  /// 차트의 높이
  final double height;

  /// 차트의 폭
  final double width;

  /// 상승 캔들 색상 (기본값: 빨강)
  final Color upColor;

  /// 하락 캔들 색상 (기본값: 파랑)
  final Color downColor;

  /// 그리드 색상
  final Color gridColor;

  /// 축 색상
  final Color axisColor;

  /// 텍스트 색상
  final Color textColor;

  const CandlestickChart({
    Key? key,
    required this.data,
    this.height = 400,
    this.width = double.infinity,
    this.upColor = const Color(0xFFE53935), // 빨강
    this.downColor = const Color(0xFF1976D2), // 파랑
    this.gridColor = const Color(0xFFE0E0E0),
    this.axisColor = const Color(0xFF424242),
    this.textColor = const Color(0xFF757575),
  }) : super(key: key);

  @override
  State<CandlestickChart> createState() => _CandlestickChartState();
}

class _CandlestickChartState extends State<CandlestickChart> {
  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) {
      return SizedBox(
        height: widget.height,
        width: widget.width,
        child: const Center(child: Text('No data available')),
      );
    }

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: CustomPaint(
        painter: CandleChartPainter(
          data: widget.data,
          upColor: widget.upColor,
          downColor: widget.downColor,
          gridColor: widget.gridColor,
          axisColor: widget.axisColor,
          textColor: widget.textColor,
        ),
        size: Size(widget.width, widget.height),
      ),
    );
  }
}
