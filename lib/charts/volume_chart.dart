import 'package:flutter/material.dart';
import 'candle_data.dart';
import 'volume_chart_painter.dart';

/// 거래량 차트 위젯
class VolumeChart extends StatefulWidget {
  /// 캔들 데이터 리스트
  final List<CandleData> data;

  /// 차트의 높이
  final double height;

  /// 차트의 폭
  final double width;

  /// 바 색상 (기본값: 회색)
  final Color barColor;

  /// 그리드 색상
  final Color gridColor;

  /// 텍스트 색상
  final Color textColor;

  const VolumeChart({
    Key? key,
    required this.data,
    this.height = 150,
    this.width = double.infinity,
    this.barColor = const Color(0xFF9E9E9E),
    this.gridColor = const Color(0xFFE0E0E0),
    this.textColor = const Color(0xFF757575),
  }) : super(key: key);

  @override
  State<VolumeChart> createState() => _VolumeChartState();
}

class _VolumeChartState extends State<VolumeChart> {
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
        painter: VolumeChartPainter(
          data: widget.data,
          barColor: widget.barColor,
          gridColor: widget.gridColor,
          textColor: widget.textColor,
        ),
        size: Size(widget.width, widget.height),
      ),
    );
  }
}
