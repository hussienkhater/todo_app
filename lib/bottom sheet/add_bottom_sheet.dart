import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/models/task_model.dart';
import 'package:todo_project/providers/show_date_picker.dart';

class AddBottomSheet extends StatefulWidget {
  const AddBottomSheet({super.key});

  @override
  State<AddBottomSheet> createState() => _AddBottomSheetState();
}
DateTime selectedDate = DateTime.now();
var titleController= TextEditingController();
var subTitleController= TextEditingController();

class _AddBottomSheetState extends State<AddBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var pro= Provider.of<ShowDatePickerProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add New Task",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 20,
          ),
          TextFormField(
            controller: titleController,
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(18),),
              labelText: "Title"
            ),
          ),
          SizedBox(
            height: 20,
          ),
          TextFormField(
            controller: subTitleController,
            decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(18),),
                labelText: "Description"
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text("Select Date",style: TextStyle(fontSize: 20),),
          SizedBox(
            height: 10,
          ),
          InkWell(
            onTap: (){
              pro.selectDateFun(context);
            },
            child: Text(selectedDate.toString().substring(0,10),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.primaryColor,
                  fontSize: 16,
              ),
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(12),
              backgroundColor: AppColors.primaryColor,
            ),
              onPressed: (){
              TaskModel task = TaskModel(
                userId: FirebaseAuth.instance.currentUser!.uid,
                  title: titleController.text,
                  subTitle: subTitleController.text,
                  date: DateUtils.dateOnly(selectedDate).millisecondsSinceEpoch
              );
              FireBaseFunction.addTask(task);
              Navigator.pop(context);
              },
              child: Text('Add Task',
                style: TextStyle(
                  fontSize: 24,
            color: Colors.white
          ),
              ),
          ),
        ],
      ),
    );
  }
}
