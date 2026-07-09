import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tasky/models/taskModel.dart';
import 'CustomeCheckbox.dart';

class HighTaskItem extends StatefulWidget {
  const HighTaskItem({
    super.key,
    required this.task,
    required this.index,
    required this.onCheck,
  });

  final TaskModel task;
  final int index;
  final Function(bool?, int?) onCheck;

  @override
  State<HighTaskItem> createState() => _HighTaskItemState();
}

class _HighTaskItemState extends State<HighTaskItem> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xFF282828),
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
          Text(
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            widget.task.taskName,
            maxLines: 1,
            style: TextStyle(
              overflow: TextOverflow.ellipsis,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: widget.task.isDone ? Color(0xFFA0A0A0) : Color(0xFFffffff),
              decoration:
                  widget.task.isDone
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
