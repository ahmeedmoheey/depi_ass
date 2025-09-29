import 'package:flutter/material.dart';

import '../utils/assets_manager.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.black,
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 18,
              ),
            ),
            SizedBox(width: 10),
            Column(children: [
              Text('Owner'),
              Row(children: [
                Text('3h'),
                SizedBox(width: 5),
                Icon(Icons.public)
              ])
            ])
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Text(
            'My post ',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        Row(
          children: [
            const Text('100'),
            const SizedBox(width: 6),
            Image.asset(
              AssetsManager.image4,
              height: 28,
            ),
            const Spacer(),
            const Text('100 Comments')
          ],
        ),
        const Divider(
          thickness: 2,
        ),
        Row(
          children: [
            Image.asset(
              AssetsManager.image5,
              height: 28,
            ),
            const SizedBox(width: 6),
            const Text('Like'),
            const Spacer(),
            Image.asset(
             AssetsManager.image2,
              height: 28,
            ),
            const SizedBox(width: 6),
            const Text('Comment'),
            const Spacer(),
            Image.asset(
              AssetsManager.image6,
              height: 28,
            ),
            const SizedBox(width: 6),
            const Text('share')
          ],
        ),
        const Divider(
          thickness: 2,
        ),
      ],
    );
  }
}

