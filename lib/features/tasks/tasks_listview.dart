import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/helper/taskItem.dart';
import 'package:tasky/models/taskModel.dart';

class TasksListView extends StatefulWidget {
  const TasksListView({
    super.key,
    required this.tasks,
    required this.onCheck,
    required this.onDelete,
    required this.onEdit,
  });

  final List<TaskModel> tasks;
  final Function(bool? value, int? index) onCheck;
  final Function(int? id) onDelete;
  final Function onEdit;

  @override
  State<TasksListView> createState() => _TasksListViewState();
}

class _TasksListViewState extends State<TasksListView> {
  @override
  Widget build(BuildContext context) {
    return widget.tasks.isEmpty
        ? Center(child: Text("No Data", style: TextStyle(fontSize: 24)))
        : ListView.separated(
          itemCount: widget.tasks.length,
          itemBuilder: (context, index) {
            return TaskItem(
              task: widget.tasks[index],
              index: index,
              onCheck: widget.onCheck,
              onDelete: widget.onDelete,
              onEdit:widget.onEdit,
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 8);
          },
        );
  }
}
