import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';
import 'package:objectbox/objectbox.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/constants.dart';
import '../models/note_model.dart';
import '../models/note_model_box.dart';
part 'note_state.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteInitial());
  var noteBox = Hive.box<NoteModel>(Constants.kNoteBox);
  final store = getIt.get<Store>();
  int color = Colors.orange.value;
  //========================================================
  void addNote({required String title, required String subTitle}) async {
    emit(AddNoteLoading());

    try {
      store.box<NoteModelBox>().put(
        NoteModelBox(
          title: title,
          content: subTitle,
          date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
          color: color,
        ),
      );
      // await noteBox.add(
      //   NoteModel(
      //     title: title,
      //     subTitle: subTitle,
      //     date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
      //     color: color,
      //   ),
      // );
      emit(AddNoteSuccess());
    } catch (e) {
      emit(AddNoteFailure(e.toString()));
      log(e.toString());
    }
  }
}
