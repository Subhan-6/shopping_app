import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart'; 

class TodoItem extends StatelessWidget {
  final bool isChecked;
  final String todotext;
  final Function(bool?)? onChanged;
   final Function(BuildContext)? deleteFunction; // ✅ add this
  
  const TodoItem({super.key ,
   required this.isChecked ,
    required this.onChanged ,
    required this.todotext,
     required this.deleteFunction, 
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Slidable(
        endActionPane: ActionPane(motion: const StretchMotion() ,
        children: [
          SlidableAction(
            onPressed: deleteFunction,
            icon: Icons.delete,
            backgroundColor: const Color.fromARGB(255, 186, 52, 42),
            borderRadius:BorderRadius.circular(12), 
          ),
        ],
        ),
        child: Padding( padding: const EdgeInsets.symmetric(vertical: 0.2),
          child: Container(
            height: 60,
            decoration: BoxDecoration(color:const Color.fromARGB(187, 206, 201, 206),
            borderRadius: BorderRadius.circular(12),
            ),
            child: Row(children: [
              Checkbox(value: isChecked, onChanged: onChanged),
              Text(todotext,
              style: TextStyle(decoration: isChecked ?
              TextDecoration.lineThrough :TextDecoration.none,
              color: Colors.black,
              fontSize: 18, ),
              )
            ],),
          ),
        ),
      ),
    );
    }
}