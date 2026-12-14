import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app/Features/HOME/presentation/Cubit/notes_home_cubit.dart';
import 'package:notes_app/Features/HOME/Domain/notes_entity.dart';

Future<dynamic> addNewNodes(BuildContext context) {
  String? title;
  String? content;
  return showModalBottomSheet(
    backgroundColor: const Color.fromARGB(255, 85, 79, 79),
    context: context,
    builder: (context) {
      return Container(
        margin: .all(25),
        height: 500,
        width: .maxFinite,
        child: Column(
          // mainAxisAlignment: .spaceAround,
          children: [
            TextField(
              onChanged: (value) {
                title = value;
              },
              decoration: InputDecoration(
                hintText: "Title",
                hintStyle: TextStyle(color: Colors.amber),

                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 25),
            TextField(
              onChanged: (value) {
                content = value;
              },
              maxLines: 10,
              minLines: 5,
              decoration: InputDecoration(
                hintText: " write your notes Content",
                labelText: "Content",
                hintStyle: TextStyle(color: Colors.amber),
                labelStyle: TextStyle(color: Colors.amber),
                floatingLabelBehavior: .auto,
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 55),

            ElevatedButton(
              onPressed: () {
                if (content == null || title == null) {
                  return;
                }
                context.read<NotesHomeCubit>().addNotes(
                  NotesEntity.fromAdding(title: title, content: content),
                );
                Navigator.of(context).pop();
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: Size(.maxFinite, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
              ),
              child: Text("Add"),
            ),
          ],
        ),
      );
    },
  );
}
