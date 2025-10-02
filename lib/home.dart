import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/bottom%20sheet/add_bottom_sheet.dart';
import 'package:todo_project/providers/my_provider.dart';
import 'package:todo_project/register/sign_in.dart';
import 'package:todo_project/tabs/setting_tab.dart';
import 'package:todo_project/tabs/task_tab.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  static const String routeName = "Home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selctedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var pro = Provider.of<MyProvider>(context);
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text(
          "ToDO App ${pro.userModel?.name}",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(onPressed: (){
            FirebaseAuth.instance.signOut();
            Navigator.pushNamedAndRemoveUntil(context, SignInAcc.routeName, (route)=>false);
          }, icon: Icon(Icons.logout))
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(
            color: Colors.white,
            width: 3,
          ),
        ),
        backgroundColor: AppColors.primaryColor,
        child: InkWell(
            onTap: () {
              showModalBottomSheet(
                backgroundColor: Colors.white,
                isScrollControlled: true,
                context: context,
                builder: (context) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom
                    ),
                    child: AddBottomSheet(),
                  );
                },
              );
            },
            child: Icon(
              Icons.add,
              color: Colors.white,
            )),
        onPressed: () {},
      ),
      bottomNavigationBar: BottomAppBar(
        color: Color(0xFF6755A2),
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        padding: EdgeInsets.zero,
        child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            onTap: (index) {
              selctedIndex = index;
              setState(() {});
            },
            currentIndex: selctedIndex,
            showSelectedLabels: true,
            showUnselectedLabels: false,
            unselectedItemColor: AppColors.greyColor,
            selectedItemColor: AppColors.primaryColor,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
            ]),
      ),
      body: tabs[selctedIndex],
    );
  }

  List<Widget> tabs = [
    TaskTab(),
    SettingTab(),
  ];
}
