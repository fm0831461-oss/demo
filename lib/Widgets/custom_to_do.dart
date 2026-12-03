import 'dart:nativewrappers/_internal/vm/bin/vmservice_io.dart';

import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  final String text;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const MyWidget({
    super.key,
    required this.text,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Text(text),
        trailing: Row(
          children: [
            IconButton(
              onPressed: onEdit,
              icon: Icon(Icons.edit, color: Colors.blue),
            ),
            IconButton(
              onPressed: onDelete,
              icon: Icon(Icons.remove, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
