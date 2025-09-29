
import 'package:assigment_depi/screens/register.dart';
import 'package:flutter/material.dart';

import '../custom_widgets/button_login_widget.dart';
import '../custom_widgets/custom_text_field.dart';
import '../utils/assets_manager.dart';
import '../utils/constant_manager.dart';
import '../utils/text_styles.dart';
import '../utils/validator.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final GlobalKey<FormState> _login = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          ConstantManager.logIn,
          style: TextStyles.appBarTitle,
        ),
      ),
      body: Form(
        key: _login,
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

                ButtonLoginWidget(formKey: _login, emailController: emailController,passwordController: passwordController,),
                SizedBox(height:20 ,),

                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Register(),));
                  },

                  child: Text("sign up",style: TextStyle(
                    fontSize: 20
                  ),),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
