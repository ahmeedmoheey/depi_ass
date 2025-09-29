import 'package:flutter/material.dart';

import '../utils/assets_manager.dart';

class StoryWidget extends StatelessWidget {
  const StoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Image.asset(AssetsManager.image3),
        ),
        const CircleAvatar(
          radius: 22,
          backgroundColor: Colors.blue,
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),
        const Positioned(
          bottom: 5,
          left: 15,
          child: Text(
            'Owner',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        )
      ],
    );
  }
}
