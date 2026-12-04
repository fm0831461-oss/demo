// import 'package:demo/Provider/to_do_provider.dart';
// import 'package:demo/Screens/add_screen.dart';
// import 'package:demo/Screens/update_screen.dart';
// import 'package:demo/Widgets/custom_to_do.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.teal[400], // Background color for the main screen
//       body: Container(
//         padding: const EdgeInsets.only(
//           top: 60,
//           left: 20,
//           right: 20,
//           bottom: 20,
//         ), // Padding around the body content
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header Row with Icon and App Title
//             const Row(
//               children: [
//                 Icon(Icons.playlist_add_check, size: 40, color: Colors.white),
//                 Text(
//                   "ToDayDo",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 40,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),

//             // Displaying total number of tasks
//             Consumer<ToDoProvider>(
//               builder: (context, taskObject, child) {
//                 final total = taskObject.model?.tasks.length ?? 0;
//                 return Text(
//                   "$total Tasks", // Show total tasks count
//                   style: const TextStyle(color: Colors.white, fontSize: 18),
//                 );
//               },
//             ),
//             const SizedBox(height: 20), // Spacing between elements
//             // Main task list container
//             Expanded(
//               child: Container(
//                 height: 300,
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.all(Radius.circular(20)),
//                 ),

//                 // Consumer to get the tasks list from TaskProvider
//                 child: Consumer<ToDoProvider>(
//                   builder: (context, taskObject, child) {
//                     final tasks = taskObject.model?.tasks; // List of tasks

//                     if (tasks == null) {
//                       taskObject.get();
//                       return const Center(child: CircularProgressIndicator());
//                     } else {
//                       // Build a list of tasks if data is available
//                       return ListView.builder(
//                         itemCount: tasks.length,
//                         itemBuilder: (context, index) {
//                           return CustomToDo(
//                             text: tasks[index].title,

//                             onEdit: () {
//                               showModalBottomSheet(
//                                 context: context,
//                                 builder: (_) {
//                                   return UpdateScreen(
//                                     id: tasks[index].id,
//                                     oldT: tasks[index].title,
//                                   );
//                                 },
//                               );
//                             },

//                             onDelete: () {
//                               taskObject.delete(id: tasks[index].id);
//                             },
//                           );
//                         },
//                       );
//                     }
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // Floating Action Button to open the add task screen
//       // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: () {
//       //     // Show the modal bottom sheet for adding a new task
//       //     showModalBottomSheet(
//       //       context: context,
//       //       builder: (context) {
//       //         return AddScreen();
//       //       },
//       //     );
//       //   },
//       //   backgroundColor: Colors.red[400],
//       //   shape: RoundedRectangleBorder(
//       //     borderRadius: BorderRadius.circular(30.0),
//       //   ),
//       //   child: const Icon(Icons.add, color: Colors.white),
//       // ),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () =>
//             showModalBottomSheet(context: context, builder: (_) => AddScreen()),
//       ),
//     );
//   }
// }
import 'package:demo/Provider/to_do_provider.dart';
import 'package:demo/Screens/add_screen.dart';
import 'package:demo/Screens/update_screen.dart';
import 'package:demo/Widgets/custom_to_do.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Container(
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.playlist_add_check, size: 40, color: Colors.white),
                Text("TDayDo"),
              ],
            ),
            Consumer<ToDoProvider>(
              builder: (context, value, child) {
                final total = value.model?.tasks.length ?? 0;
                return Text("$total Tasks");
              },
            ),
            Expanded(
              child: Container(
                child: Consumer<ToDoProvider>(
                  builder: (context, value, child) {
                    final data = value.model?.tasks;
                    if (data == null) {
                      return Center(child: CircularProgressIndicator());
                    } else {
                      return ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                          return CustomToDo(
                            text: data[index].title,
                            onEdit: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (_) {
                                  return UpdateScreen(
                                    id: data[index].id,
                                    oldT: data[index].title,
                                  );
                                },
                              );
                            },
                            onDelete: () {
                              value.delete(id: data[index].id);
                            },
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(context: context, builder: (_) => AddScreen());
          Icon(Icons.add);
        },
      ),
    );
  }
}
