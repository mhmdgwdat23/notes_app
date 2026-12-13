import 'package:material_ui/material_ui.dart';

class EditNotesView extends StatelessWidget {
  const EditNotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Edit Notes'), centerTitle: true),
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
          onTap: () {},
          child: Text('Edit your notes here'),
        ),
      ),
    );
  }
}
