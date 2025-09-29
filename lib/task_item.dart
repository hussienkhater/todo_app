import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/edit_task.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/models/task_model.dart';

class TaskItem extends StatelessWidget {
  TaskItem({super.key, required this.taskModel});
  TaskModel taskModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(15)),
      margin: EdgeInsets.symmetric(horizontal: 12),
      height: 115,
      width: double.infinity,
      child: Slidable(
        startActionPane: ActionPane(
          extentRatio: 0.5,
          motion: const DrawerMotion(),
          children: [
            // زرار Delete دايمًا موجود
            SlidableAction(
              onPressed: (_) {
                FireBaseFunction.deletTask(taskModel.id);
              },
              label: "Delete",
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                bottomLeft: Radius.circular(18),
              ),
            ),

            // زرار Edit يظهر بس لو isDone == false
            if (!taskModel.isDone)
              SlidableAction(
                onPressed: (_) {
                  Navigator.pushNamed(
                    context,
                    EditTask.routeName,
                    arguments: taskModel,
                  );
                },
                label: "Edit",
                icon: Icons.edit,
                backgroundColor: Colors.blue,
              ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: taskModel.isDone == true
                      ? Colors.green
                      : AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                height: 80,
                width: 4,
              ),
              SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      taskModel.title,
                      style: TextStyle(
                          color: taskModel.isDone == true
                              ? Colors.green
                              : AppColors.primaryColor,
                          fontSize: 20),
                    ),
                    Text(
                      taskModel.subTitle,
                      style:
                          TextStyle(color: AppColors.greyColor, fontSize: 18),
                    ),
                  ],
                ),
              ),
              taskModel.isDone == true
                  ? Text(
                      "Done!",
                      style: TextStyle(fontSize: 24, color: Colors.green),
                    )
                  : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      onPressed: () {
                        taskModel.isDone = true;
                        FireBaseFunction.ubdateTask(taskModel);
                      },
                      child: Icon(
                        Icons.done,
                        color: Colors.white,
                      ),
                    )
            ],
          ),
        ),
      ),
    );
  }
}
