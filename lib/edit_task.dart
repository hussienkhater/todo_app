import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/models/task_model.dart';
import 'package:todo_project/providers/edit_show_date_picker.dart';

class EditTask extends StatefulWidget {
  final TaskModel taskModel;

  const EditTask({super.key, required this.taskModel});

  static String routeName = "EditTask";

  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {
  late DateTime editedSelectedDate;
  late TextEditingController editedTitle;
  late TextEditingController editedSupTitle;

  @override
  void initState() {
    super.initState();
    editedSelectedDate = DateTime.fromMillisecondsSinceEpoch(widget.taskModel.date);
    editedTitle = TextEditingController(text: widget.taskModel.title);
    editedSupTitle = TextEditingController(text: widget.taskModel.subTitle);
  }

  @override
  void dispose() {
    editedTitle.dispose();
    editedSupTitle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.secondaryColor,
        appBar: AppBar(
          backgroundColor: AppColors.primaryColor,
          title: const Text(
            "To Do List",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            height: 617,
            width: 352,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Edit Task",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 60),
                  TextFormField(
                    controller: editedTitle,
                    decoration: const InputDecoration(
                      labelText: "Title",
                      labelStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                  const SizedBox(height: 40),
                  TextFormField(
                    controller: editedSupTitle,
                    decoration: const InputDecoration(
                      labelText: "Task Details",
                      labelStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    "Select Time",
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: () async {
                      DateTime? picked = await context.read<EditShowDatePickerProvider>()
                          .selectDateFun(context, DateTime.now());
                      if (picked != null) {
                        setState(() {
                          editedSelectedDate = picked;
                        });
                      }
                    },
                    child: Text(
                      DateFormat('yyyy-MM-dd').format(editedSelectedDate),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor),
                      onPressed: () {
                        TaskModel task = TaskModel(
                          userId: FirebaseAuth.instance.currentUser!.uid,
                          id: widget.taskModel.id,
                          title: editedTitle.text,
                          subTitle: editedSupTitle.text,
                          date: DateUtils.dateOnly(editedSelectedDate)
                              .millisecondsSinceEpoch,
                        );
                        FireBaseFunction.ubdateTask(task);
                        Navigator.pop(context);
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(15.0),
                        child: Text(
                          "Save Changes",
                          style: TextStyle(
                              color: Colors.white, fontSize: 18),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
