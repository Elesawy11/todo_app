import 'package:flutter/material.dart';
import '../../add_task/logic/models/task_model.dart';
import 'widgets/edit_task_body.dart';

class EditTaskScreen extends StatelessWidget {
  const EditTaskScreen({super.key, required this.taskModel});
  final TaskModel taskModel;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: EditTaskBody(
      taskModel: taskModel,
    )));
  }
}
