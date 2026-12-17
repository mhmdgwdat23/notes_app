// import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:notes_app/features/home/Domain/notes_entity.dart';
import 'package:notes_app/features/home/presentation/Cubit/notes_home_cubit.dart';

// import 'package:notes_app/features/home/presentation/Views/edit_notes_view.dart';

class NotesCard extends StatelessWidget {
  const NotesCard({super.key, required this.note});
  final NotesEntity note;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20, right: 12),
      color: Colors.blue,
      child: Column(
        crossAxisAlignment: .end,
        mainAxisAlignment: .spaceBetween,
        children: [
          ListTile(
            title: Text(note.title),
            subtitle: Text(note.content),
            trailing: IconButton(
              onPressed: () {
                context.read<NotesHomeCubit>().deleteNotes(note);
              },
              icon: Icon(Icons.delete),
            ),
          ),
          //   Column(children:[Text(note.title),Text(note.content),]),
          //   IconButton(
          //     onPressed: () {
          //       context.read<NotesHomeCubit>().deleteNotes(note);
          //     },
          //     icon: Icon(Icons.delete),
          //   ),
          Text("${note.time}"),
        ],
      ),
    );
  }
}
