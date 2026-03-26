
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shopping_app/utlies/database.dart';
import 'package:shopping_app/utlies/dialog_box.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'utlies/todo_item.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

final _controller = TextEditingController();
  final _myBox = Hive.box("myBox");
  TodoDataBase db = TodoDataBase();

@override
  void initState(){
    if (_myBox.get("TODOLIST")== null){
      db.createData();
    }
    else{
      db.loadData();
    }
    super.initState();
  }
 // List TodoList=[
//["Todo",false],
//["Todo",false],
//["Todo",false],
//["Todo",false],
  //];

void deleteTask(int index){
  setState(() {
    db.TodoList.removeAt(index);
    
  });
db.updateDataBase();
}

  void checkboxChanged(bool? value ,int index){
    setState((){
      db.TodoList[index][1] = !db.TodoList[index][1];
    });
       db.updateDataBase();

  }
  void onChanged(bool? value){
    setState(() {
      
    });
  }
void saveNewTask (){
  setState(() {
    db.TodoList.add([_controller.text,false]);
    _controller.clear();
    Navigator.of(context).pop();
  });
   db.updateDataBase();
  }


  void createNewTask(){
    showDialog(context: context, builder: (context){ 
      return DialogBox(controller: _controller,
       onSave: saveNewTask ,
       onCancel: ()=>Navigator.of(context).pop(),
       );
       
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar( 
    
        title:Row(
          children: const[
            FaIcon(FontAwesomeIcons.homeAlt),
            SizedBox(width: 10,),
           Text("TODO Tasks",style: TextStyle( fontSize: 24,fontWeight: FontWeight.bold ),),
       ] ),
        backgroundColor: const Color.fromARGB(190, 238, 238, 238),
        elevation: 10,

      ),
      floatingActionButton:FloatingActionButton(
        onPressed: createNewTask ,
        backgroundColor: const Color.fromARGB(190, 238, 238, 238),
        child:const
        Icon(Icons.add,color: Colors.black,)
        
      ) ,
      body: ListView.builder(
        itemCount: db.TodoList.length,
        itemBuilder: (context,index){
        return TodoItem(isChecked: 
        db.TodoList[index][1], 
        onChanged: (value)=> checkboxChanged (value,index),
         todotext: db.TodoList[index][0],
          
 
       //  onPressed: (context)=>deleteTask(index),
           deleteFunction: (context) => deleteTask(index), // ✅ ADD THIS

         );
      },
        )
      
      );
  }
}