import 'package:demo/Provider/to_do_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UpdateScreen extends StatelessWidget {
  final int id;
  final String oldT;
  const UpdateScreen({super.key, required this.id, required this.oldT});

  @override
  Widget build(BuildContext context) {
    String newT = oldT;
    final pro = context.read<ToDoProvider>();
    return Container(
      child: Column(
        children: [
          Text("Update Text"),
          SizedBox(height: 20),
          TextField(
            controller: TextEditingController(text: oldT),
            onChanged: (value) {
              newT = value;
            },
          ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              if (newT.trim().isNotEmpty) {
                pro.update(upTxt: newT, id: id);
              }
              Navigator.pop(context);
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }
}
