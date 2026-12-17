import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app/features/home/Domain/notes_entity.dart';
import 'package:notes_app/features/home/presentation/Cubit/notes_home_cubit.dart';
import 'package:notes_app/features/home/presentation/Widgets/custom_text_field.dart';

// ignore: must_be_immutable
class AddNewNodesSheet extends StatelessWidget {
  String? title;
  String? content;
  new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .all(25),
      height: 500,
      width: .maxFinite,
      child: Column(
        children: [
          CustomTextField(
            hintText: "Title",
            onChanged: (value) {
              title = value;
            },
          ),
          SizedBox(height: 25),

          CustomTextField(
            hintText: "Content",
            onChanged: (value) {
              content = value;
            },
            minSize: 3,
            maxSize: 5,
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
            child: Text("Add", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
