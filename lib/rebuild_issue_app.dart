import 'package:flutter/material.dart';

/// App with excessive rebuilds issue for DevTools analysis
/// Issues:
/// 1. No const constructors where possible
/// 2. Logic in build() method
/// 3. Not extracting widgets properly

class RebuildIssueApp extends StatefulWidget {
  const RebuildIssueApp({super.key});

  @override
  State<RebuildIssueApp> createState() => _RebuildIssueAppState();
}

class _RebuildIssueAppState extends State<RebuildIssueApp> {
  int _counter = 0;
  String _status = 'Ready';

  void _incrementCounter() {
    setState(() {
      _counter++;
      _status = 'Counter updated';
    });
  }

  @override
  Widget build(BuildContext context) {
    // ISSUE: Creating objects in build() causes unnecessary rebuilds
    final expensiveWidget = _buildExpensiveWidget();
    
    // ISSUE: Logic in build() method
    final displayText = _counter > 10 ? 'High count!' : 'Low count';
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          // ISSUE: Not using const
          title: Text('Rebuild Issue App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // ISSUE: Not using const
              Text(
                'You have pushed the button this many times:',
              ),
              // ISSUE: Creating Text widget without const
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              // ISSUE: Logic in build
              Text(displayText),
              // ISSUE: Expensive widget rebuilt every time
              expensiveWidget,
              ElevatedButton(
                onPressed: _incrementCounter,
                // ISSUE: Not using const
                child: Text('Increment'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ISSUE: This widget is rebuilt every time parent rebuilds
  Widget _buildExpensiveWidget() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Status: $_status'),
          // ISSUE: Creating list in build
          ...List.generate(5, (index) => Text('Item $index')),
        ],
      ),
    );
  }
}

