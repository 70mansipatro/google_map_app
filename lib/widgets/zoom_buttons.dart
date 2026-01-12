import 'package:flutter/material.dart';

class ZoomButtons extends StatelessWidget {
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;

  const ZoomButtons({super.key, required this.onZoomIn, required this.onZoomOut});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      bottom: 100,
      child: Column(
        children: [
          FloatingActionButton(
            mini: true,
            onPressed: onZoomIn,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            mini: true,
            onPressed: onZoomOut,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
