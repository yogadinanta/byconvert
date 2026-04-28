import 'package:flutter/material.dart';

class ProviderWidget extends StatelessWidget {
  final String name;
  final String imagePath;

  const ProviderWidget(this.name, this.imagePath, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Image.asset(imagePath),
            ),
          ),
          const SizedBox(height: 6),
          Text(name),
        ],
      ),
    );
  }
}