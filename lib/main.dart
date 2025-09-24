import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  // Get text color based on counter value
  Color _getTextColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter > 50) {
      return Colors.green;
    } else {
      return Colors.orange;
    }
  }

  // Increment counter (Ignite button)
  void _incrementCounter() {
    setState(() {
      if (_counter < 100) {
        _counter++;
        if (_counter == 100) {
          _showLiftoffDialog();
        }
      }
    });
  }

  // Decrement counter (Abort button)
  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  // Reset counter
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  // Show liftoff popup
  void _showLiftoffDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('LIFTOFF!'),
          content: Text('Congratulations! The rocket has launched successfully!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: Colors.blue,
              child: Text(
                _counter == 100 ? 'LIFTOFF!' : '$_counter',
                style: TextStyle(
                  fontSize: 50.0,
                  color: _getTextColor(),
                ),
              ),
            ),
          ),
          
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
                if (_counter == 100) {
                  _showLiftoffDialog();
                }
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          SizedBox(height: 20),

          // Ignite Button
          ElevatedButton(
            onPressed: _counter < 100 ? _incrementCounter : null,
            child: Text('Ignite'),
          ),

          SizedBox(height: 10),

          // Abort Button  
          ElevatedButton(
            onPressed: _counter > 0 ? _decrementCounter : null,
            child: Text('Abort'),
          ),

          SizedBox(height: 10),

          // Reset Button
          ElevatedButton(
            onPressed: _resetCounter,
            child: Text('Reset'),
          ),
        ],
      ),
    );
  }
}
