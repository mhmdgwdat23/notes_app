import 'package:material_ui/material_ui.dart';
import 'package:notes_app/Features/HOME/presentation/Widgets/node_list_vies.dart';
import 'package:notes_app/Features/HOME/presentation/helper/show_botom_sheet.dart';

// import 'package:notes_app/features/Home/Domain/notes_entity.dart';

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
          addNewNodes(context);
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: NotesListViw(),
    );
  }
}
