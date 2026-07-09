import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/features/tasks/tasks_listview.dart';
import 'package:tasky/models/taskModel.dart';

import '../../services/preferences_manager.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  List<TaskModel> tasks = [];

  void loadTasks(){
    final beforeDecoded = PreferencesManager().getString("tasks");
    if (beforeDecoded != null) {
      final decodedTasks = jsonDecode(beforeDecoded) as List<dynamic>;
      setState(() {
        tasks =
            decodedTasks
                .map((element) => TaskModel.fromJson(element))
                .where((element) => element!.isDone == false)
                .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text("To Do Tasks", style: TextStyle(fontSize: 20)),
        ),
        Expanded(
          child: TasksListView(
            tasks: tasks,
            onCheck: (bool? value, int? index) async {
              setState(() {
                tasks[index!].isDone = value ?? false;
              });
              final updatedTasks = tasks.map((e) => e.toJson()).toList();
              final allData = PreferencesManager().getString("tasks");
              if (allData != null) {
                List<TaskModel> allDataList =
                (jsonDecode(allData) as List)
                    .map((e) => TaskModel.fromJson(e))
                    .toList();
                final int newIndex = allDataList.indexWhere((e)=> e.id == tasks[index!].id);
                print(newIndex);
                allDataList[newIndex].isDone = tasks[index!].isDone;
                final encodedTasks = jsonEncode(allDataList);
                await PreferencesManager().setString("tasks", encodedTasks);
                loadTasks();
              }
            },
            onDelete: (int? id) {
              _onDelete(id!);
            },
            onEdit: (){
              loadTasks();
            },
          ),
        ),
      ],
    );
  }_onDelete(int id) {
    final finalTasks = PreferencesManager().getString("tasks");
    if (finalTasks != null) {
      final tasksAfterDecode = jsonDecode(finalTasks) as List<dynamic>;
      setState(() {
        final allTasks =
        tasksAfterDecode
            .map((element) => TaskModel.fromJson(element))
            .toList();
        allTasks.removeWhere((element) => element.id == id);
        PreferencesManager().setString("tasks", jsonEncode(allTasks));
        loadTasks();
      });
    }
  }
}
