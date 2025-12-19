import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class FunctionCalculator {
  double calculate(double x) {
    return x * x + x - 4;
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KN-31: Kozak\'s last Flutter App',
      home: MyHomePage(title: 'KN-31: Kozak\'s last Flutter App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final int _step = 3;
  final FunctionCalculator calculator = FunctionCalculator();

  void _incrementCounter() {
    setState(() {
      _counter += _step;
    });
  }

  @override
  Widget build(BuildContext context) {
    double yValue = calculator.calculate(_counter.toDouble());

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Counter value:',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 8),
            Text(
              '$_counter',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            Text(
              'Function: y = x^2 - 4 + x',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'y($_counter) = $yValue',
              style: TextStyle(fontSize: 24, color: Colors.blue),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: Icon(Icons.mouse),
      ),
    );
  }
}
