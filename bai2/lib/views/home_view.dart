import 'package:flutter/material.dart';
import '../models/box_color_model.dart';
import '../utils/app_constants.dart';
import '../widgets/custom_color_box.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final BoxColorModel _boxColorModel = BoxColorModel();

  void _handleDoubleTap() {
    setState(() {
      _boxColorModel.toggleColor();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              AppConstants.studentInfo,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 50),
            CustomColorBox(
              color: _boxColorModel.currentColor,
              onDoubleTap: _handleDoubleTap,
            ),
          ],
        ),
      ),
    );
  }
}
