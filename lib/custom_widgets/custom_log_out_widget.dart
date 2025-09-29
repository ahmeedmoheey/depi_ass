import 'package:flutter/material.dart';

import '../utils/constant_manager.dart';
import '../utils/text_styles.dart';

class CustomLogOutWidget extends StatelessWidget {
  const CustomLogOutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: () {
        Navigator.pushNamedAndRemoveUntil(context, "/login",(route) => false,);
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(10),
        ),
        child:  const Center(child: Text(ConstantManager.logOut,style: TextStyles.buttonText,)),
      ),
    );
  }
}
