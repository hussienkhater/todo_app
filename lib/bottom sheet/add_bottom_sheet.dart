import 'package:flutter/material.dart';
import 'package:todo_project/app_colors.dart';

class AddBottomSheet extends StatefulWidget {
  const AddBottomSheet({super.key});

  @override
  State<AddBottomSheet> createState() => _AddBottomSheetState();
}
DateTime selectedDate = DateTime.now();

class _AddBottomSheetState extends State<AddBottomSheet> {
  @override
  Widget build(BuildContext context) {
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
              return SelectDateFun();
            },
            child: Text(selectedDate.toString().substring(0,10),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.primaryColor,
                  fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  SelectDateFun() async{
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
      setState(() {

      });
    }
  }
}
