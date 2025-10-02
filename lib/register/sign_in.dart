import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/home.dart';
import 'package:todo_project/providers/my_provider.dart';
import 'package:todo_project/register/create_acc.dart';

class SignInAcc extends StatelessWidget {
  SignInAcc({super.key});
  static const routeName = "SignIn";

  var emailAddressControler = TextEditingController();
  var passwordControler = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<MyProvider>(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Login",
          style: TextStyle(color: AppColors.primaryColor, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(
              height: 70,
            ),
            TextField(
              controller: emailAddressControler,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: "Email Address",
              ),
            ),
            SizedBox(
              height: 40,
            ),
            TextField(
              controller: passwordControler,
              keyboardType: TextInputType.text,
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
                FireBaseFunction.signInAccount(
                  emailAddressControler.text,
                  passwordControler.text,
                  onSuccess: () {
                    provider.initUser();
                    Future.delayed(Duration(milliseconds: 500));
                    Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route)=>false);
                  },
                  onError: (message) {
                    showDialog(context: context, builder: (context)=>AlertDialog(
                      title: Text("Error"),
                      content: Text(message),
                      actions: [
                        ElevatedButton(
                            onPressed: (){},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryColor,
                            ),
                            child: Text("Okay",style: TextStyle(
                              color: Colors.white,
                            ),))
                      ],
                    ));
                  },
                );
              },
              child: Text(
                "Login",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, SignUpAcc.routeName);
          },
          child: Text.rich(
              textAlign: TextAlign.center,
              TextSpan(children: [
                TextSpan(
                    text: "Can't have Account?",
                    style: TextStyle(color: Colors.black, fontSize: 16)),
                TextSpan(
                    text: "Create One",
                    style:
                        TextStyle(color: AppColors.primaryColor, fontSize: 18))
              ])),
        ),
      ),
    );
  }
}
