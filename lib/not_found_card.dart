import 'package:flutter/material.dart';

class NotFoundCard extends StatelessWidget {
  final String city;
  final VoidCallback onSearchAgain;

  const NotFoundCard({super.key, required this.city, required this.onSearchAgain});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 48),
            const SizedBox(height: 8),
            Text('City not found', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('We couldn\'t find "$city". Try another city.', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: onSearchAgain, child: const Text('Search again')),
          ],
        ),
      ),
    );
  }
}
