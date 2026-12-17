// import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app/features/home/presentation/Cubit/notes_home_cubit.dart';
import 'package:notes_app/features/home/presentation/Cubit/notes_home_states.dart';
import 'package:notes_app/features/home/presentation/Widgets/note_card.dart';

// import 'package:notes_app/features/Home/Domain/notes_entity.dart';

class NotesListView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesHomeCubit, NotesHomeStates>(
      builder: (BuildContext context, NotesHomeStates state) {
        if (state is EmptyNotesStates) {
          return Align(
            alignment: .center,
            child: Padding(
              padding: .only(top: 350),
              child: Text("No Notes", style: TextStyle(fontSize: 30)),
            ),
          );
        }
        if (state is LoadedNotesState) {
          return Expanded(
            child: SizedBox(
              width: .maxFinite,
              height: .infinity,
              child: ListView.builder(
                itemCount: state.notes.length,
                itemBuilder: (context, index) => NotesCard(
                  note: state.notes[(state.notes.length - 1) - index],
                ),
              ),
            ),
          );
        }
        return Container();
      },
    );
  }
}
