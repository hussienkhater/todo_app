import 'package:calendar_timeline/calendar_timeline.dart';
import 'package:flutter/material.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/task_item.dart';

class TaskTab extends StatefulWidget {
  TaskTab({super.key});

  @override
  State<TaskTab> createState() => _TaskTabState();
}

class _TaskTabState extends State<TaskTab> {
  DateTime date= DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CalendarTimeline(
          initialDate: date,
          firstDate: DateTime.now().subtract(Duration(days: 365)),
          lastDate: DateTime.now().add(Duration(days: 365)),
          onDateSelected: (dateTime) {
            date=dateTime;
            setState(() {

            });
          },
          leftMargin: 20,
          monthColor: AppColors.greyColor,
          dayColor: AppColors.primaryColor,
          activeDayColor: Colors.white,
          activeBackgroundDayColor: AppColors.primaryColor,
          dotColor: Colors.white,
          selectableDayPredicate: (date) => date.day != 23,
          locale: 'en_ISO',
        ),
        SizedBox(
          height: 12,
        ),
        StreamBuilder(
            stream: FireBaseFunction.getTasks(date),
            builder: (context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return CircularProgressIndicator();
              }
              if(snapshot.hasError){
                return Center(
                  child: Column(
                    children: [
                      Text("Some Thing Error"),
                      ElevatedButton(onPressed: (){}, child: Text("Try Again"))
                    ],
                  ),
                );
              }
              var tasks=snapshot.data?.docs.map((doc)=>doc.data()).toList();
              if(tasks!.isEmpty){
                return Text("No Tasks");
              }
              return Expanded(
                child: ListView.separated(
                    itemBuilder: (context, index) {
                      return TaskItem(taskModel: tasks[index],
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      height: 12,
                    ),
                    itemCount: tasks.length),
              );
            },
        )

      ],
    );
  }
}
