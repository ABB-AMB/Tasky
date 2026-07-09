import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:tasky/features/add_task/add_task_screen.dart';
import 'package:tasky/core/helper/custom_svg_picture.dart';
import 'package:tasky/features/tasks/high_tasks_listview.dart';
import 'package:tasky/models/taskModel.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/helper/CustomeCheckbox.dart';
import '../tasks/sliver_tasks_listview.dart';
import '../../services/preferences_manager.dart';
import 'components/achieved_tasks.dart';
import 'components/home_screen_appbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "Gust";
  List<TaskModel> tasks = [];
  List<TaskModel> highTasksList = [];
  int totalTasks = 0;
  int totalDoneTasks = 0;
  double percent = 0;
  String? imagePath;
  String motivation_quote = "One Task a Time, One step closer.";

  @override
  void initState() {
    super.initState();

    getTasksList();
    _calculateTasksProgress();
    _getHighPriorityTasks();
    getUserDetails();
  }

  void getTasksList() async {
    final finalTasks = PreferencesManager().getString("tasks");
    if (finalTasks != null) {
      final tasksAfterDecode = jsonDecode(finalTasks) as List<dynamic>;
      tasks =
          tasksAfterDecode
              .map((element) => TaskModel.fromJson(element))
              .toList();
      _calculateTasksProgress();
      setState(() {});
    }
  }

  _onDelete(int id) {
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
        _calculateTasksProgress();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        height: 40,
        child: FloatingActionButton.extended(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          backgroundColor: Color(0xff15B86C),
          label: Text("Add New Task"),
          icon: Icon(Icons.add),
          onPressed: () async {
            final bool? isAdded = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddTaskScreen()),
            );
            if (isAdded != null && isAdded) {
              getTasksList();
            }
          },
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: HomeScreenAppBar(
              imagePath: imagePath,
              userName: userName,
              motivation_quote: motivation_quote,
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: Text(
              "Yuhuu ,Your work Is ",
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
          SliverToBoxAdapter(
            child: Row(
              children: [
                Text(
                  "almost done ! ",
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                CustomSvgPicture.withoutColor(
                  path: "lib/assets/images/waving_hand.svg",
                  width: 32,
                  height: 32,
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: AchievedTasks(
              totalDoneTasks: totalDoneTasks,
              totalTasks: totalTasks,
              percent: percent,
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 8)),
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "High Priority Tasks",
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        ...tasks.reversed
                            .where((task) => task.taskPriority)
                            .take(4)
                            .map((task) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 30,
                                  child: Row(
                                    children: [
                                      CustomCheckbox(
                                        value: task.isDone,
                                        onChanged: (bool? value) async {
                                          final allData = PreferencesManager()
                                              .getString("tasks");
                                          if (allData != null) {
                                            final dataList =
                                                (jsonDecode(allData)
                                                        as List<dynamic>)
                                                    .map(
                                                      (_element) =>
                                                          TaskModel.fromJson(
                                                            _element,
                                                          ),
                                                    )
                                                    .toList();

                                            task.isDone = value ?? false;
                                            dataList[tasks.indexOf(task)]
                                                    .isDone =
                                                tasks[tasks.indexOf(task)]
                                                    .isDone;
                                            final encodedTasks = jsonEncode(
                                              dataList,
                                            );
                                            await PreferencesManager()
                                                .setString(
                                                  "tasks",
                                                  encodedTasks,
                                                );
                                            _calculateTasksProgress();
                                            _getHighPriorityTasks();
                                            setState(() {});
                                          }
                                        },
                                      ),
                                      Expanded(
                                        child: Text(
                                          task.taskName,
                                          style:
                                              task.isDone
                                                  ? Theme.of(
                                                    context,
                                                  ).textTheme.titleLarge
                                                  : Theme.of(
                                                    context,
                                                  ).textTheme.titleMedium,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => HighTasksListView(
                                  onCheck: _onCheck,
                                  onDelete: (int? id) {
                                    if (id == null) return;
                                    // _onDelete(id);
                                  },
                                  onEdit: () {
                                    getTasksList();
                                  },
                                ),
                          ),
                        );
                        getTasksList();
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1,
                            color:
                                ThemeController.isDark()
                                    ? Color(0xFF6E6E6E)
                                    : Color(0xFFD1DAD6),
                          ),
                        ),
                        child: CustomSvgPicture(
                          path: "lib/assets/images/top_right.svg",
                          width: 10,
                          height: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: Text(
              "My Tasks",
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverTasksListView(
            tasks: tasks,
            onCheck: _onCheck,
            onDelete: (int? id) {
              if (id == null) return;
              _onDelete(id);
            },
            onEdite: () {
              getTasksList();
            },
          ),
        ],
      ),
    );
  }

  _onCheck(bool? value, int? index) async {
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
      _calculateTasksProgress();
      _getHighPriorityTasks();
      setState(() {});
    }
  }

  void getUserDetails() async {
    userName = PreferencesManager().getString("userName") ?? "Gust";
    motivation_quote =
        PreferencesManager().getString("motivation_quote") ??
        "One task at a time. One step closer.";
    imagePath = PreferencesManager().getString("imagePath");

    setState(() {});
  }

  _calculateTasksProgress() {
    setState(() {
      totalTasks = tasks.length;
      totalDoneTasks = tasks.where((element) => element.isDone).length;
      percent = totalTasks == 0.0 ? 0.0 : (totalDoneTasks / totalTasks);
    });
  }

  _getHighPriorityTasks() async {
    final highPriorityTasks = PreferencesManager().getString("tasks") ?? "";

    setState(() {
      final decodedTask = jsonDecode(highPriorityTasks) as List<dynamic>;
      if (decodedTask != null) {
        List<TaskModel> highTasks =
            decodedTask
                .map((element) => TaskModel.fromJson(element))
                .where((element) => element.taskPriority)
                .toList();
        highTasksList = highTasks;
      }
    });
  }
}
