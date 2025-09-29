import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../bottom sheet/add_bottom_sheet.dart';

class ShowDatePickerProvider extends ChangeNotifier{

  Future<DateTime?> selectDateFun(context) async{
    DateTime? chosenDate = await showDatePicker(
        context: context,
        builder: (context,child){
          return Theme(
              data: ThemeData.light().copyWith(
                  colorScheme: ColorScheme.light(
                      primary: AppColors.primaryColor,
                      onPrimary: Colors.white,
                      surface: AppColors.secondaryColor
                  )
              ),
              child: child!);
        },
        initialDate: selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365))
    );
    if (chosenDate != null){
      selectedDate = chosenDate;
    }
    notifyListeners();
  }
}