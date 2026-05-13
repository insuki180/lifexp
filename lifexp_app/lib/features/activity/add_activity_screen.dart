import 'package:flutter/material.dart';

class AddActivityScreen extends StatelessWidget {
  const AddActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Activity')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: TextField(
          maxLines: 5,
          decoration: InputDecoration(
            labelText: 'What did you complete?',
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}
