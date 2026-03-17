import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/pointer_display_widget.dart';
import '../models/pointer_data.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  PointerData _pointerData = PointerData(x: 0, y: 0);

  void _updatePointer(double x, double y) {
    setState(() {
      _pointerData = PointerData(x: x, y: y);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 5: Pointer Events cơ bản'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              Constants.studentInfo,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: PointerDisplayWidget(
              pointerData: _pointerData,
              onPointerUpdate: _updatePointer,
            ),
          ),
        ],
      ),
    );
  }
}
