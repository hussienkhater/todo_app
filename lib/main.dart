import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_project/edit_task.dart';
import 'package:todo_project/providers/edit_show_date_picker.dart';
import 'package:todo_project/providers/my_provider.dart';
import 'package:todo_project/providers/show_date_picker.dart';
import 'package:todo_project/register/create_acc.dart';
import 'package:todo_project/register/sign_in.dart';
import 'firebase_options.dart';
import 'home.dart';
import 'models/task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseFirestore.instance.enableNetwork();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MyProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => ShowDatePickerProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => EditShowDatePickerProvider(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<MyProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: provider.firebaseUser == null
          ? SignInAcc.routeName
          : HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        EditTask.routeName: (context) {
          final task = ModalRoute.of(context)!.settings.arguments as TaskModel;
          return EditTask(taskModel: task);
        },
        SignInAcc.routeName: (context) => SignInAcc(),
        SignUpAcc.routeName: (context) => SignUpAcc(),
      },
    );
  }
}
