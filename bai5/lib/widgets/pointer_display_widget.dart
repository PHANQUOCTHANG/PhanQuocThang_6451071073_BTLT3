import 'package:flutter/material.dart';
import '../models/pointer_data.dart';

class PointerDisplayWidget extends StatelessWidget {
  final PointerData pointerData;
  final Function(double x, double y) onPointerUpdate;

  const PointerDisplayWidget({
    super.key,
    required this.pointerData,
    required this.onPointerUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (PointerEvent details) {
        onPointerUpdate(details.position.dx, details.position.dy);
      },
      onPointerMove: (PointerEvent details) {
        onPointerUpdate(details.position.dx, details.position.dy);
      },
      child: Container(
        width: double.infinity,
        height: double.infinity,
        margin: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.lightBlue[50],
          border: Border.all(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          'Tọa độ: (${pointerData.x.toStringAsFixed(1)}, ${pointerData.y.toStringAsFixed(1)})',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blueAccent,
          ),
        ),
      ),
    );
  }
}
