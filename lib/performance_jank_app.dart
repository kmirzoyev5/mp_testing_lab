import 'package:flutter/material.dart';
import 'dart:math';

/// App with performance jank for profiling exercise
/// Issues:
/// 1. Heavy synchronous computation in build()
/// 2. No memoization of expensive calculations
/// 3. Rebuilding expensive widgets unnecessarily

class PerformanceJankApp extends StatefulWidget {
  const PerformanceJankApp({super.key});

  @override
  State<PerformanceJankApp> createState() => _PerformanceJankAppState();
}

class _PerformanceJankAppState extends State<PerformanceJankApp> {
  int _counter = 0;
  List<int> _data = [];

  void _incrementCounter() {
    setState(() {
      _counter++;
      // ISSUE: Heavy computation in setState callback
      _data = _generateLargeList();
    });
  }

  // ISSUE: Expensive operation called during build
  List<int> _generateLargeList() {
    final random = Random();
    return List.generate(10000, (index) => random.nextInt(1000));
  }

  // ISSUE: Heavy computation in build method
  int _calculateSum() {
    int sum = 0;
    for (int i = 0; i < 100000; i++) {
      sum += i;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    // ISSUE: Expensive calculation in build() - runs every rebuild
    final expensiveResult = _calculateSum();

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Performance Jank App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Counter: $_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              // ISSUE: Expensive result displayed, recalculated on every rebuild
              Text('Expensive Calculation: $expensiveResult'),
              const SizedBox(height: 20),
              // ISSUE: Building large list widget on every rebuild
              SizedBox(
                height: 200,
                child: ListView.builder(
                  itemCount: _data.length,
                  itemBuilder: (context, index) {
                    // ISSUE: Complex widget building in list
                    return Container(
                      padding: const EdgeInsets.all(8),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Text('Item $index: ${_data[index]}'),
                          // ISSUE: More complex nested widgets
                          ...List.generate(5, (i) => Icon(Icons.star, size: 16)),
                        ],
                      ),
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text('Increment (Causes Jank)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

