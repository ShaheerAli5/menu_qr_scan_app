import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../models/food_model.dart';

class Viewer3DScreen extends StatelessWidget {
  final FoodItem foodItem;
  const Viewer3DScreen({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${foodItem.name} - 3D View'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          ModelViewer(
            src: foodItem.modelUrl.isNotEmpty 
                ? foodItem.modelUrl 
                : 'https://modelviewer.dev/shared-assets/models/Astronaut.glb', // Fallback for demo
            alt: "A 3D model of ${foodItem.name}",
            ar: true,
            autoRotate: true,
            cameraControls: true,
            backgroundColor: Colors.white,
            exposure: 1.0,
            shadowIntensity: 1.0,
            loading: Loading.eager,
          ),
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.touch_app, color: Colors.orange),
                  SizedBox(width: 10),
                  Text(
                    'Rotate, Zoom or Pan to explore',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
