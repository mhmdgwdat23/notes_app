// import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app/Features/HOME/presentation/Cubit/notes_home_cubit.dart';
import 'package:notes_app/Features/HOME/presentation/Views/edit_notes_view.dart';
import 'package:notes_app/Features/HOME/Domain/notes_entity.dart';

class NotesCard extends StatelessWidget {
  const NotesCard({super.key, required this.note});
  final NotesEntity note;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      color: Colors.grey,
      height: 250,
      width: double.maxFinite,
      child: InkWell(
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const EditNotesView()),
          );
        },
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(note.title),
            IconButton(
              onPressed: () {
                context.read<NotesHomeCubit>().deleteNotes(note);
              },
              icon: Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}
