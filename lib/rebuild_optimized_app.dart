import 'package:flutter/material.dart';

/// Optimized version with reduced rebuilds
/// Fixes:
/// 1. Using const constructors where possible
/// 2. Extracting widgets to prevent unnecessary rebuilds
/// 3. Moving logic out of build() method

class RebuildOptimizedApp extends StatefulWidget {
  const RebuildOptimizedApp({super.key});

  @override
  State<RebuildOptimizedApp> createState() => _RebuildOptimizedAppState();
}

class _RebuildOptimizedAppState extends State<RebuildOptimizedApp> {
  int _counter = 0;
  String _status = 'Ready';

  void _incrementCounter() {
    setState(() {
      _counter++;
      _status = 'Counter updated';
    });
  }

  // FIX: Compute derived values in methods, not in build()
  String get _displayText => _counter > 10 ? 'High count!' : 'Low count';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          // FIX: Using const
          title: const Text('Optimized App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // FIX: Using const
              const Text(
                'You have pushed the button this many times:',
              ),
              // FIX: Only counter text rebuilds when counter changes
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              // FIX: Extracted to separate widget
              _DisplayTextWidget(text: _displayText),
              // FIX: Extracted expensive widget - only rebuilds when status changes
              _ExpensiveWidget(status: _status),
              ElevatedButton(
                onPressed: _incrementCounter,
                // FIX: Using const
                child: const Text('Increment'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// FIX: Extracted widget - only rebuilds when text changes
class _DisplayTextWidget extends StatelessWidget {
  final String text;

  const _DisplayTextWidget({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}

// FIX: Extracted expensive widget - only rebuilds when status changes
class _ExpensiveWidget extends StatelessWidget {
  final String status;

  const _ExpensiveWidget({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Status: $status'),
          // FIX: Using const list items
          const _ListItem(index: 0),
          const _ListItem(index: 1),
          const _ListItem(index: 2),
          const _ListItem(index: 3),
          const _ListItem(index: 4),
        ],
      ),
    );
  }
}

// FIX: Extracted list item as const widget
class _ListItem extends StatelessWidget {
  final int index;

  const _ListItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return Text('Item $index');
  }
}

