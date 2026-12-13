import 'package:material_ui/material_ui.dart';
import 'package:notes_app/Features/HOME/presentation/Views/edit_notes_view.dart';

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
        onPressed: () {},
        child: const Icon(Icons.add),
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
}
