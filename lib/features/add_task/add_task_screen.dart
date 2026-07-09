import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/core/helper/custom_text_form_field.dart';
import 'package:tasky/models/taskModel.dart';

import '../../services/preferences_manager.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  /// TODO : Dispose this controller
  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isHighPriority = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("New Task")),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                                  this.isHighPriority = value;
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
                    if (_formKey.currentState?.validate() ?? false) {
                      List<dynamic> tasks = [];
                      final taskBeforeDecode = PreferencesManager().getString("tasks");
                      if (taskBeforeDecode != null) {
                        tasks = jsonDecode(taskBeforeDecode);
                      }
                      final task = TaskModel(
                        id :tasks.length+1,
                        taskName: taskNameController.text,
                        taskDesc: taskDescController.text,
                        taskPriority: isHighPriority,
                      );
                      tasks.add(task.toJson());
                      final taskEncoded = jsonEncode(tasks);
                      await PreferencesManager().setString("tasks", taskEncoded);
                      Navigator.pop(context,true);
                    }
                  },
                  icon: Icon(Icons.add),
                  label: Text(
                    "Add Task",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
