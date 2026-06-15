import 'package:flutter/material.dart';

class CreateProfileScreen extends StatelessWidget {
  const CreateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create musician profile')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Display name')),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(labelText: 'Primary instrument'),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(labelText: 'Bio'),
              minLines: 3,
              maxLines: 5,
            ),
            SizedBox(height: 24),
            Text(
              'Next: connect this screen to the backend Create Profile endpoint.',
            ),
          ],
        ),
      ),
    );
  }
}
