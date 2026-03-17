import 'package:flutter/material.dart';

class LongPressCard extends StatelessWidget {
  const LongPressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Long press detected'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: const Card(
        elevation: 4,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 40.0),
          child: Text(
            'Press and hold me',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
