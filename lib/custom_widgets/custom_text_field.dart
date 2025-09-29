  import 'package:flutter/material.dart';

  class CustomTextField extends StatelessWidget {
      CustomTextField({super.key,  this.icon,  this.obsucureText, required this.controller,required this.textInputType, this.validator, required this.title});
   final String title;
    final Icon? icon;
    final bool?  obsucureText ;
    TextEditingController? controller = TextEditingController();
    TextInputType textInputType ;
      final String? Function(String?)? validator;



    @override
    Widget build(BuildContext context) {
      return TextFormField(
        obscureText: obsucureText??false,
        validator: validator,
        keyboardType:
        textInputType,
        controller: controller,
        decoration: InputDecoration(
            border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(12)
            ),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(12)
            ),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(12)
            ),
            prefixIcon: icon,
            hintText: "$title",
            hintStyle: TextStyle(
                color: Colors.grey.withOpacity(.5)
            )
        ),

      );
    }
  }
