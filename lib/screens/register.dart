import 'package:assigment_depi/screens/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../custom_widgets/button_login_widget.dart';
import '../custom_widgets/custom_text_field.dart';
import '../utils/assets_manager.dart';
import '../utils/constant_manager.dart';
import '../utils/text_styles.dart';
import '../utils/validator.dart';

class Register extends StatelessWidget {
   Register({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final GlobalKey<FormState> _signUp = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    void signUp() async {
      if (_signUp.currentState!.validate()) {
        try {
          UserCredential user = await FirebaseAuth.instance
              .createUserWithEmailAndPassword(email: emailController.text.trim(),
              password: passwordController.text.trim());
          print("Register Success");
          Future.delayed(const Duration(seconds: 4), () {
            // Navigator.of(context).pop();
            Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
          });
        } on FirebaseAuthException catch (e) {
          if (e.code == 'weak-password') {
          } else if (e.code == 'email-already-in-use') {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5)
                ),
                content: Text("The account already exists for that email.",)));
          }
        }
      }
    }

    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          ConstantManager.logIn,
          style: TextStyles.appBarTitle,
        ),
      ),
      body: Form(
        key: _signUp,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Image.asset(
                  AssetsManager.image1,
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  title: ConstantManager.enterYourEmail,
                  controller: emailController,
                  textInputType: TextInputType.emailAddress,
                  icon: Icon(Icons.email, color: Colors.grey.withOpacity(.5)),
                  validator: (value) {
                    return AppValidator.validate(
                      input: value ?? "",
                      validName: AppValidatorName.email,
                    );
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  title: ConstantManager.enterYourPass,
                  controller: passwordController,
                  textInputType: TextInputType.text,
                  obsucureText: true,
                  icon: Icon(Icons.lock, color: Colors.grey.withOpacity(.5)),
                  validator: (value) {
                    return AppValidator.validate(
                      input: value ?? "",
                      validName: AppValidatorName.password,
                    );
                  },
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () {
                      signUp();
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: Colors.white),
                    ),
                    child: Center(
                      child: Text("SignUp", style: TextStyles.buttonText),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );



  }

}

