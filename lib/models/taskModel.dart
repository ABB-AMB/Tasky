class TaskModel {
  final String taskName;
  final String taskDesc;
  final bool taskPriority;
  bool isDone = false;
  static int counter = 0;
  final int id;

  TaskModel({
    required this.taskName,
    required this.taskDesc,
    required this.taskPriority,
    this.isDone = false,
    required this.id
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json["id"],
      taskName: json["taskName"],
      taskDesc: json["taskDesc"],
      taskPriority: json["taskPriority"],
      isDone: json["isDone"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "taskName": taskName,
      "taskDesc": taskDesc,
      "taskPriority": taskPriority,
      "isDone": isDone,
      "id": id,
    };
  }
}
