import 'package:flutter/material.dart';
import 'preview_screen.dart';

class AllergyScreen extends StatelessWidget {
  final allergies = ['Dairy', 'Nuts', 'Gluten'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Allergies (Optional)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...allergies.map((a) => CheckboxListTile(
                value: false,
                onChanged: (_) {},
                title: Text(a),
              )),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PreviewScreen()),
              );
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}
