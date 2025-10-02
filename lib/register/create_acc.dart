import 'package:flutter/material.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/register/sign_in.dart';

class SignUpAcc extends StatelessWidget {
  SignUpAcc({super.key});
  static const routeName = "SignUp";

  var nameControler = TextEditingController();
  var ageControler = TextEditingController();
  var phoneControler = TextEditingController();
  var emailAddressControler = TextEditingController();
  var passwordControler = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Sign up",
          style: TextStyle(color: AppColors.primaryColor, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(
                  height: 70,
                ),
                TextFormField(
                  controller: nameControler,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Name",
                  ),
                ),
                SizedBox(
                  height: 40,
                ),
                TextFormField(
                  controller: ageControler,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your age";
                    }
                    if(int.parse(value)<10){
                      return "Under 10 years";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Age",
                  ),
                ),
                SizedBox(
                  height: 40,
                ),
                TextFormField(
                  controller: phoneControler,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your number";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Phone",
                  ),
                ),
                SizedBox(
                  height: 40,
                ),
                TextFormField(
                  controller: emailAddressControler,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your e-mail";
                    }
                    final bool emailValid =
                    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[gmail]+\.[com]+")
                        .hasMatch(value);
                    if(!emailValid){
                      return "Please enter valid e-mail";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Email Address",
                  ),
                ),
                SizedBox(
                  height: 40,
                ),
                TextFormField(
                  controller: passwordControler,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your password";
                    }
                    RegExp regex =
                    RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
                    if (!regex.hasMatch(value)) {
                        return 'Enter valid password';
                      } else {
                        return null;
                      }
                  },
                  decoration: InputDecoration(
                    labelText: "Password",
                  ),
                ),
                SizedBox(
                  height: 80,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      FireBaseFunction.createAccount(
                        name: nameControler.text,
                        age: int.parse(ageControler.text),
                        phone: int.parse(phoneControler.text),
                        emailAddressControler.text,
                        passwordControler.text,
                        onSuccess: () {
                          Navigator.pushNamedAndRemoveUntil(
                              context, SignInAcc.routeName, (route) => false);
                        },
                        onError: (message) {
                          showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                    title: Text("Error"),
                                    content: Text(message),
                                    actions: [
                                      ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                AppColors.primaryColor,
                                          ),
                                          child: Text(
                                            "Okay",
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ))
                                    ],
                                  ));
                        },
                      );
                    }
                  },
                  child: Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Text.rich(
              textAlign: TextAlign.center,
              TextSpan(children: [
                TextSpan(
                    text: "Already have Acc?",
                    style: TextStyle(color: Colors.black, fontSize: 16)),
                TextSpan(
                    text: "Login",
                    style:
                        TextStyle(color: AppColors.primaryColor, fontSize: 18))
              ])),
        ),
      ),
    );
  }
}
