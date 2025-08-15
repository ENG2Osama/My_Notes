import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}
class MyApp extends StatefulWidget{
  @override
  State<MyApp> createState() {
return StateMyApp();
  }

}class StateMyApp extends State<MyApp>{
  @override
  int IndexSelect=0;
  Widget build(BuildContext context) {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: IndexSelect,
        selectedItemColor: Colors.lightBlue,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(fontSize: 15),


        backgroundColor: Colors.black,
        onTap: (val){
          setState(() {
            IndexSelect=val;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline_sharp),label: 'Create'
          ),
          BottomNavigationBarItem(icon: Icon(Icons.document_scanner_outlined),label: 'Note'),
          BottomNavigationBarItem(icon: Icon(Icons.task_alt),label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_sharp),label: 'Calendsr'),
        ],
      ),

    ),
  );
  }

}
