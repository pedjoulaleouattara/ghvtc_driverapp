import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM Pattern - Home'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MVVM Architecture with BLoC (Cubit)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Project Structure:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            _buildStructureInfo(),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // TODO: Navigate to users view
              },
              child: const Text('View Users'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStructureInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStructureItem('• core/ - Shared utilities and constants'),
        _buildStructureItem('• data/ - Data layer with repositories and models'),
        _buildStructureItem('• domain/ - Business logic and entities'),
        _buildStructureItem('• presentation/ - Views, ViewModels and UI'),
        _buildStructureItem('• shared/ - Shared widgets and helpers'),
      ],
    );
  }

  Widget _buildStructureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}
