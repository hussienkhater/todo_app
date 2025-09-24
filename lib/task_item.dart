import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo_project/app_colors.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25)
      ),
      margin: EdgeInsets.symmetric(horizontal: 12),
      height: 115,
      width: double.infinity,
      child: Slidable(
        startActionPane: ActionPane(
          extentRatio: .5,
          motion: DrawerMotion(),
            children: [
              SlidableAction(
                  onPressed: (context){},
                label: "Delete",
                icon: Icons.delete,
                backgroundColor: Colors.red,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(18),bottomLeft: Radius.circular(18)),
              ),
              SlidableAction(
                onPressed: (context){},
                label: "Edit",
                icon: Icons.edit,
                backgroundColor: Colors.blue,
              )
            ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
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
                    Text('Task Title',
                      style: TextStyle(
                          color: AppColors.primaryColor,
                        fontSize: 20
                      ),
                    ),
                    Text('Task Description',
                      style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 18
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                ),
                  onPressed: (){},
                  child: Icon(Icons.done,color: Colors.white,),
              )
            ],
          ),
        ),
      ),
    );
  }
}
