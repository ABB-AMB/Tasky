import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/features/tasks/tasks_listview.dart';
import 'package:tasky/models/taskModel.dart';

import '../../services/preferences_manager.dart';

class HighTasksListView extends StatefulWidget {
  const HighTasksListView({
    super.key,
    required this.onCheck,
    required this.onDelete,
    required this.onEdit,
  });

  final Function(bool? value, int? index) onCheck;
  final Function(int? id) onDelete;
  final Function onEdit;

  @override
  State<HighTasksListView> createState() => _HighTasksListViewState();
}

class _HighTasksListViewState extends State<HighTasksListView> {
  List<TaskModel> tasks = [];

  @override
  void initState() {
    loadTasks();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("High Priority Tasks")),
      body: TasksListView(
        tasks: tasks,
        onCheck: (bool? value, int? index) async {
          final allData = PreferencesManager().getString("tasks");
          if (allData != null) {
            final dataList =
                (jsonDecode(allData) as List<dynamic>)
                    .map((_element) => TaskModel.fromJson(_element))
                    .toList();
            tasks[index!].isDone = value ?? false;
            dataList[index].isDone = tasks[index].isDone;
            final encodedTasks = jsonEncode(dataList);
            await PreferencesManager().setString("tasks", encodedTasks);
            setState(() {});
          }
        },
        onDelete: (int? id) {
          final finalTasks = PreferencesManager().getString("tasks");
          if (finalTasks != null) {
            final tasksAfterDecode = jsonDecode(finalTasks) as List<dynamic>;
            setState(() {
              tasks =
                  tasksAfterDecode
                      .map((element) => TaskModel.fromJson(element))
                      .toList();
              tasks.removeWhere((element) => element.id == id);
              final updatedTasks = tasks.map((e) => e.toJson()).toList();
              PreferencesManager().setString("tasks", jsonEncode(updatedTasks));
              loadTasks();
            });
          }
        },
        onEdit: () {
          print("from high tasks");
            final beforeDecoded = PreferencesManager().getString("tasks");
            if (beforeDecoded != null) {
              final decodedTasks = jsonDecode(beforeDecoded) as List<dynamic>;
              setState(() {
                tasks =
                    decodedTasks
                        .map((element) => TaskModel.fromJson(element))
                        .where((element) => element!.taskPriority)
                        .toList();
              });
            }
          
        },
      ),
    );
  }

  void loadTasks() async {
    final beforeDecoded = PreferencesManager().getString("tasks");
    if (beforeDecoded != null) {
      final decodedTasks = jsonDecode(beforeDecoded) as List<dynamic>;
      setState(() {
        tasks =
            decodedTasks
                .map((element) => TaskModel.fromJson(element))
                .where((element) => element!.taskPriority)
                .toList();
      });
    }
  }
}
