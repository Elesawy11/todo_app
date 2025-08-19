import 'package:bloc/bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:meta/meta.dart';
import 'package:todo_app/core/di/service_locator.dart';
import '../../../../core/helpers/constants.dart';
import '../../../../objectbox.g.dart';
import '../models/note_model.dart';
import '../models/note_model_box.dart';
part 'fetch_note_state.dart';

class FetchNoteCubit extends Cubit<FetchNoteState> {
  FetchNoteCubit() : super(FetchNoteInitial());
  final store = getIt.get<Store>();
  void fetchNotes() {
    // var noteBox = Hive.box<NoteModel>(Constants.kNoteBox);
    final box = store.box<NoteModelBox>().getAll();
    try {
      emit(FetchNoteSuccess(notesList: box));
    } catch (e) {
      emit(FetchNoteFailure(e.toString()));
    }
  }
}
