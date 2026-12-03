class Task {
  final int id;
  final String title;
  final String description;
  final String status;
  final String createdAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createdAt,
  });
}

class ToDoModel {
  final List<Task> tasks;
  final String message;
  final bool status;
  ToDoModel({required this.tasks, required this.message, required this.status});
  factory ToDoModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["todoList"]
        .map<Task>(
          (item) => Task(
            id: item["id"],
            title: item["title"] ?? "",
            description: item["description"] ?? "",
            status: item["status"] ?? "",
            createdAt: item["createdAt"] ?? "",
          ),
        )
        .toList();
    return ToDoModel(
      tasks: json["tasks"],
      message: json["message"],
      status: json["status"],
    );
  }
}
