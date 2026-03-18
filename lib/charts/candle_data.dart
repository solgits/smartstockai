/// 캔들 차트의 단일 캔들을 나타내는 데이터 모델
class CandleData {
  /// x축 위치 (시간 또는 날짜)
  final double x;

  /// 시가 (Open price)
  final double open;

  /// 고가 (High price)
  final double high;

  /// 저가 (Low price)
  final double low;

  /// 종가 (Close price)
  final double close;

  /// 거래량 (거래량이 필요한 경우)
  final double? volume;

  /// 텍스트 레이블 (날짜 또는 시간)
  final String? label;

  CandleData({
    required this.x,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    this.volume,
    this.label,
  });

  /// 캔들이 상승했는지 여부 (종가 >= 시가)
  bool get isUpper => close >= open;

  /// 몸통의 상위 가격 (max(open, close))
  double get bodyTop => open > close ? open : close;

  /// 몸통의 하위 가격 (min(open, close))
  double get bodyBottom => open < close ? open : close;

  /// 심지의 상단 (고가)
  double get wickTop => high;

  /// 심지의 하단 (저가)
  double get wickBottom => low;
}
