import 'package:demo/Provider/to_do_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String newT = "";
    final Pro = context.read<ToDoProvider>();
    return Container(
      padding: EdgeInsets.all(30),
      child: Column(
        children: [
          Text(
            "Add Task",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              color: Colors.teal[400],
              fontWeight: FontWeight.bold,
            ),
          ),
          TextField(
            textAlign: .center,
            onChanged: (value) {
              newT = value;
            },
          ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              if (newT.trim() != "") {
                Pro.add(newTxt: newT);
              }
              Navigator.pop(context);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }
}
