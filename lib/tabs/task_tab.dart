import 'package:calendar_timeline/calendar_timeline.dart';
import 'package:flutter/material.dart';
import 'package:todo_project/app_colors.dart';
import 'package:todo_project/task_item.dart';

class TaskTab extends StatelessWidget {
  const TaskTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CalendarTimeline(
          initialDate: DateTime.now(),
          firstDate: DateTime.now().subtract(Duration(days: 365)),
          lastDate: DateTime.now().add(Duration(days: 365)),
          onDateSelected: (date) => print(date),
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
        Expanded(
          child: ListView.separated(
              itemBuilder: (context, index) {
                return TaskItem();
              },
              separatorBuilder: (context, index) => SizedBox(
                    height: 12,
                  ),
              itemCount: 30),
        )
      ],
    );
  }
}
