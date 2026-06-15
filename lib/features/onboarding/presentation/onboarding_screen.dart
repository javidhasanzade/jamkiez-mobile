import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:jamkiez_mobile/app/router/app_routes.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('JamKiez')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            const Text(
              'Find musicians in your Kiez.',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'JamKiez helps musicians in Berlin find bandmates, jam partners, and local music connections.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                context.go(AppRoutes.createProfile);
              },
              child: const Text('Create profile'),
            ),
          ],
        ),
      ),
    );
  }
}
