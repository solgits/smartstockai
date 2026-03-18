import 'package:flutter/material.dart';
import 'package:smartstockai/charts/candle_data.dart';
import 'package:smartstockai/charts/candlestick_chart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartStockAI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'SmartStockAI - 주식 분석'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late List<CandleData> candleData;

  @override
  void initState() {
    super.initState();
    candleData = _generateSampleData();
  }

  /// 샘플 캔들 데이터 생성
  List<CandleData> _generateSampleData() {
    return [
      CandleData(
        x: 0,
        open: 100,
        high: 105,
        low: 95,
        close: 102,
        volume: 1500000,
        label: '1월',
      ),
      CandleData(
        x: 1,
        open: 102,
        high: 108,
        low: 100,
        close: 106,
        volume: 1800000,
        label: '2월',
      ),
      CandleData(
        x: 2,
        open: 106,
        high: 110,
        low: 104,
        close: 108,
        volume: 1200000,
        label: '3월',
      ),
      CandleData(
        x: 3,
        open: 108,
        high: 112,
        low: 106,
        close: 105,
        volume: 2100000,
        label: '4월',
      ),
      CandleData(
        x: 4,
        open: 105,
        high: 110,
        low: 100,
        close: 103,
        volume: 1600000,
        label: '5월',
      ),
      CandleData(
        x: 5,
        open: 103,
        high: 115,
        low: 102,
        close: 114,
        volume: 2300000,
        label: '6월',
      ),
      CandleData(
        x: 6,
        open: 114,
        high: 116,
        low: 110,
        close: 112,
        volume: 1900000,
        label: '7월',
      ),
      CandleData(
        x: 7,
        open: 112,
        high: 118,
        low: 111,
        close: 117,
        volume: 2400000,
        label: '8월',
      ),
      CandleData(
        x: 8,
        open: 117,
        high: 122,
        low: 115,
        close: 120,
        volume: 1700000,
        label: '9월',
      ),
      CandleData(
        x: 9,
        open: 120,
        high: 125,
        low: 118,
        close: 123,
        volume: 2200000,
        label: '10월',
      ),
      CandleData(
        x: 10,
        open: 123,
        high: 128,
        low: 120,
        close: 125,
        volume: 2000000,
        label: '11월',
      ),
      CandleData(
        x: 11,
        open: 125,
        high: 130,
        low: 122,
        close: 128,
        volume: 1850000,
        label: '12월',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '주식 가격 추이',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 500,
              child: CandlestickChart(
                data: candleData,
                upColor: const Color(0xFFE53935),
                downColor: const Color(0xFF1976D2),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: null,
    );
  }
}
