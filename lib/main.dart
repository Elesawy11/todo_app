import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:todo_app/core/di/service_locator.dart';
import 'core/helpers/constants.dart';
import 'core/routing/app_router.dart';
import 'features/add_note/logic/models/note_model.dart';
import 'features/add_task/logic/models/task_model.dart';
import 'simple_bloc_observer.dart';
import 'todo_list.dart';

void main(List<String> args) async {
  await Hive.initFlutter();
  serviceLocator();

  WidgetsFlutterBinding.ensureInitialized();

  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(Constants.kNoteBox);
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox<TaskModel>(Constants.kTaskBox);
  Bloc.observer = SimpleBlocObserver();

  runApp(TodoListApp(appRouter: AppRouter()));
}
