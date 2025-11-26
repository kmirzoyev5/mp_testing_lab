import 'package:flutter/material.dart';
import 'dart:math';

/// Optimized version with performance improvements
/// Fixes:
/// 1. Memoization of expensive calculations
/// 2. Moving heavy computation out of build()
/// 3. Using const and efficient widgets

class PerformanceOptimizedApp extends StatefulWidget {
  const PerformanceOptimizedApp({super.key});

  @override
  State<PerformanceOptimizedApp> createState() => _PerformanceOptimizedAppState();
}

class _PerformanceOptimizedAppState extends State<PerformanceOptimizedApp> {
  int _counter = 0;
  List<int> _data = [];
  int? _cachedSum; // FIX: Cache expensive calculation

  @override
  void initState() {
    super.initState();
    // FIX: Initialize data once, not on every increment
    _data = _generateLargeList();
    _cachedSum = _calculateSum();
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
      // FIX: Only regenerate data if needed, or do it asynchronously
      if (_counter % 10 == 0) {
        _data = _generateLargeList();
      }
    });
  }

  // FIX: Keep expensive operation but call it less frequently
  List<int> _generateLargeList() {
    final random = Random();
    return List.generate(1000, (index) => random.nextInt(1000)); // Reduced size
  }

  // FIX: Memoize expensive calculation
  int _calculateSum() {
    if (_cachedSum != null) {
      return _cachedSum!;
    }
    int sum = 0;
    for (int i = 0; i < 100000; i++) {
      sum += i;
    }
    _cachedSum = sum;
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    // FIX: Use cached value instead of recalculating
    final expensiveResult = _cachedSum ?? _calculateSum();

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Optimized Performance App'),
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
              // FIX: Display cached result
              Text('Expensive Calculation: $expensiveResult'),
              const SizedBox(height: 20),
              // FIX: Use more efficient list view with const widgets
              SizedBox(
                height: 200,
                child: ListView.builder(
                  itemCount: _data.length,
                  itemBuilder: (context, index) {
                    // FIX: Simplified widget, extracted to separate class
                    return _ListItem(
                      index: index,
                      value: _data[index],
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text('Increment (Optimized)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// FIX: Extracted widget for better performance
class _ListItem extends StatelessWidget {
  final int index;
  final int value;

  const _ListItem({
    required this.index,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text('Item $index: $value'),
          // FIX: Using const icons
          const Icon(Icons.star, size: 16),
          const Icon(Icons.star, size: 16),
          const Icon(Icons.star, size: 16),
          const Icon(Icons.star, size: 16),
          const Icon(Icons.star, size: 16),
        ],
      ),
    );
  }
}

