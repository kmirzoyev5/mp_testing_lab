import 'package:flutter/material.dart';
import 'package:testing/login_screen.dart';


void main() {
  runApp(const TestingLabApp());
}

/// Main app widget with responsive design for cross-device testing
class TestingLabApp extends StatelessWidget {
  const TestingLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Testing Lab',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ResponsiveHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Responsive home screen that adapts to different device sizes
/// Supports: small phone, large phone, tablet portrait, tablet landscape
class ResponsiveHomeScreen extends StatelessWidget {
  const ResponsiveHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isTablet = screenWidth >= 600;
    final isLandscape = screenWidth > screenHeight;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Testing Lab Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.login),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
            tooltip: 'Go to Login Screen',
          ),
        ],
      ),
      body: _buildResponsiveBody(context, isTablet, isLandscape),
    );
  }

  Widget _buildResponsiveBody(
    BuildContext context,
    bool isTablet,
    bool isLandscape,
  ) {
    if (isTablet && isLandscape) {
      // Tablet landscape: Use row layout
      return Row(
        children: [
          Expanded(
            flex: 1,
            child: _buildMenuSection(context),
          ),
          const VerticalDivider(),
          Expanded(
            flex: 2,
            child: _buildContentSection(context, isTablet),
          ),
        ],
      );
    } else if (isTablet) {
      // Tablet portrait: Use column with expanded sections
      return Column(
        children: [
          Expanded(
            flex: 1,
            child: _buildMenuSection(context),
          ),
          const Divider(),
          Expanded(
            flex: 2,
            child: _buildContentSection(context, isTablet),
          ),
        ],
      );
    } else {
      // Phone (small or large): Use single column with scroll
      return SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMenuSection(context),
            const SizedBox(height: 24),
            _buildContentSection(context, isTablet),
          ],
        ),
      );
    }
  }

  Widget _buildMenuSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Lab Exercises',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _buildMenuButton(
            context,
            'Login Screen',
            Icons.login,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
          const SizedBox(height: 8),
          _buildMenuButton(
            context,
            'Counter App',
            Icons.add_circle,
            () {
              // Navigate to counter app if needed
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
      ),
    );
  }

  Widget _buildContentSection(BuildContext context, bool isTablet) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to Flutter Testing Lab',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text(
            'This app demonstrates various testing and debugging scenarios:',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          _buildInfoCard(
            context,
            'Unit Tests',
            'Calculator, Auth Service with Mocking',
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            context,
            'Widget Tests',
            'Counter App, Login Form Validation',
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            context,
            'Integration Tests',
            'Complete Sign-In Flow',
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            context,
            'Performance & Debugging',
            'Rebuild Optimization, Performance Profiling',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, String description) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

