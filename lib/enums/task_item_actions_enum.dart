enum TaskItemActionsEnum {

  done (name: "Complete / UnComplete"),
  delete (name: "Delete"),
  edit (name: "Edit");

  final String name;
  const TaskItemActionsEnum ({required this.name});
}