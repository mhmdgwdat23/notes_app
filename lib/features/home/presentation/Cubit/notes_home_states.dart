
import 'package:notes_app/features/home/Domain/notes_entity.dart';

class NotesHomeStates {}

class EmptyNotesStates extends NotesHomeStates {}

class LoadedNotesState extends NotesHomeStates {
  final List<NotesEntity> notes;

  new({required this.notes});
}
