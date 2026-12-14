import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app/Features/HOME/presentation/Cubit/notes_home_cubit.dart';
import 'package:notes_app/Features/HOME/presentation/Views/edit_notes_view.dart';
import 'package:notes_app/features/Home/Domain/notes_entity.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Notes App'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,

        onPressed: () {
          AddNewNodes(context);
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Container(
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
          child: Text('Welcome to Notes App'),
        ),
      ),
    );
  }

  Future<dynamic> AddNewNodes(BuildContext context) {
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
}
