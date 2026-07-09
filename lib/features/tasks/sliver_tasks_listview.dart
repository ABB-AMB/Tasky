import 'package:flutter/material.dart';
import 'package:tasky/core/helper/taskItem.dart';
import 'package:tasky/models/taskModel.dart';

class SliverTasksListView extends StatefulWidget {
  const SliverTasksListView({
    super.key,
    required this.tasks,
    required this.onCheck,
    required this.onDelete,
    required this.onEdite,
  });

  final List<TaskModel> tasks;
  final Function(bool? value, int? index) onCheck;
  final Function(int? id) onDelete;
  final Function onEdite;

  @override
  State<SliverTasksListView> createState() => _SliverTasksListViewState();
}

class _SliverTasksListViewState extends State<SliverTasksListView> {
  @override
  Widget build(BuildContext context) {
    return widget.tasks.isEmpty
        ? SliverToBoxAdapter(
          child: Center(child: Text("No Data", style: TextStyle(fontSize: 24))),
        )
        : SliverList.separated(
          itemCount: widget.tasks.length,
          itemBuilder: (context, index) {
            return TaskItem(
              task: widget.tasks[index],
              index: index,
              onCheck: widget.onCheck,
              onDelete: widget.onDelete,
              onEdit: () {
                widget.onEdite();
              },
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 8);
          },
        );
  }
}
