import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/features/home/Domain/notes_entity.dart';
import 'package:notes_app/features/home/presentation/Cubit/notes_home_states.dart';

class NotesHomeCubit extends Cubit<NotesHomeStates> {
  new() : super(EmptyNotesStates());

  List<NotesEntity> _notesList = [];

  void addNotes(NotesEntity note) {
    _notesList.add(note);

    emit(LoadedNotesState(notes: _notesList));
  }

  void deleteNotes(NotesEntity note) {
    _notesList = _notesList.where((e) => e != note).toList();
    if (_notesList.isEmpty) {
      emit(EmptyNotesStates());
      return;
    } else {
      emit(LoadedNotesState(notes: _notesList));
    }
  }
}
