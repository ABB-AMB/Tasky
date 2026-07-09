import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tasky/enums/task_item_actions_enum.dart';
import 'package:tasky/models/taskModel.dart';
import '../../services/preferences_manager.dart';
import '../theme/theme_controller.dart';
import 'CustomeCheckbox.dart';
import 'custom_text_form_field.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({
    super.key,
    required this.task,
    required this.index,
    required this.onCheck,
    required this.onDelete,
    required this.onEdit,
  });

  final TaskModel task;
  final int index;
  final Function(bool?, int?) onCheck;
  final Function(int?) onDelete;
  final Function onEdit;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      width: double.infinity,
      // height: 72,
      child: Row(
        children: [
          CustomCheckbox(
            value: widget.task.isDone,
            onChanged: (bool? value) {
              widget.onCheck(value, widget.index);
            },
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textAlign:
                      widget.task.taskDesc == null
                          ? TextAlign.center
                          : TextAlign.start,
                  widget.task.taskName,
                  maxLines: 1,
                  style:
                      widget.task.isDone
                          ? Theme.of(context).textTheme.titleLarge
                          : Theme.of(context).textTheme.titleMedium,
                ),
                if (widget.task.taskDesc.isNotEmpty)
                  Text(
                    widget.task.taskDesc,
                    maxLines: 1,
                    style:
                        widget.task.isDone
                            ? Theme.of(context).textTheme.titleLarge
                            : Theme.of(context).textTheme.titleMedium,
                  ),
              ],
            ),
          ),
          PopupMenuButton(
            onSelected: (value) async {
              switch (value) {
                case TaskItemActionsEnum.done:
                  widget.onCheck(!widget.task.isDone, widget.index);
                  break;
                case TaskItemActionsEnum.delete:
                  _showDialog(context);
                  break;
                case TaskItemActionsEnum.edit:
                  final result = await _showBottomSheet(context, widget.task);
                  if (result == true) {
                    widget.onEdit();
                  }
                  break;
              }
            },
            icon: Icon(
              Icons.more_vert,
              size: 24,
              color:
                  ThemeController.isDark()
                      ? Color(0xFFC6C6C6)
                      : Color(0xFF3A4640),
            ),
            itemBuilder:
                (context) => [
                  ...TaskItemActionsEnum.values.map(
                    (e) => PopupMenuItem(child: Text(e.name), value: e),
                  ),
                ],
          ),
        ],
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Task!?"),
          content: Text("Are you sure you want to delete this task?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                widget.onDelete(widget.task.id);
              },
              child: Text(
                "Delete",
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.copyWith(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<bool?> _showBottomSheet(BuildContext context, TaskModel task) {
    TextEditingController taskNameController = TextEditingController(
      text: task.taskName,
    );
    TextEditingController taskDescController = TextEditingController(
      text: task.taskDesc,
    );
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    bool isHighPriority = task.taskPriority;
    return showModalBottomSheet(
      context: context,
      isDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(
                              controller: taskNameController,
                              hintText: "Finish UI design for login screen",
                              title: "Task Name",
                              validator: (String? value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "This Field is Required";
                                }
                              },
                            ),
                            SizedBox(height: 20),
                            CustomTextFormField(
                              controller: taskDescController,
                              hintText: "Finish UI design for login screen",
                              title: "Task Description",
                              maxLines: 5,
                            ),
                            SizedBox(height: 24),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "High Priority",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                  ),
                                ),
                                Switch(
                                  value: isHighPriority,
                                  onChanged: (bool value) {
                                    setState(() {
                                      isHighPriority = value;
                                    });
                                  },
                                  activeTrackColor: Color(0xff15B86C),
                                  activeColor: Color(0xffFFFCFC),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(MediaQuery.of(context).size.width, 40),
                      ),

                      onPressed: () async {
                        if (formKey.currentState?.validate() ?? false) {
                          List<dynamic> tasks = [];
                          final taskBeforeDecode = PreferencesManager()
                              .getString("tasks");
                          if (taskBeforeDecode != null) {
                            tasks = jsonDecode(taskBeforeDecode);
                          }
                          final newTask = TaskModel(
                            id: task.id,
                            taskName: taskNameController.text,
                            taskDesc: taskDescController.text,
                            taskPriority: isHighPriority,
                            isDone: task.isDone,
                          );
                          final item = tasks.firstWhere(
                            (e) => e["id"] == task.id,
                          );
                          final int index = tasks.indexOf(item);
                          tasks[index] = newTask;
                          final taskEncoded = jsonEncode(tasks);
                          await PreferencesManager().setString(
                            "tasks",
                            taskEncoded,
                          );
                          Navigator.pop(context, true);
                        }
                      },
                      icon: Icon(Icons.edit),
                      label: Text(
                        "Edit Task",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
