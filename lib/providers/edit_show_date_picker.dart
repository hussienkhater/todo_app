import 'package:flutter/material.dart';

import '../app_colors.dart';

class EditShowDatePickerProvider extends ChangeNotifier {
  DateTime? selectedDate;

  Future<DateTime?> selectDateFun(BuildContext context, DateTime initialDate) async {
    DateTime? picked = await showDatePicker(
      context: context,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: Colors.white,
              surface: AppColors.secondaryColor,
            ),
          ),
          child: child!,
        );
      },
      // ✅ لو selectedDate فاضي استخدم initialDate اللي جاي من الـ Widget
      initialDate: selectedDate ?? initialDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );

    if (picked != null) {
      selectedDate = picked;
      notifyListeners();
    }
    return picked;
  }

}
