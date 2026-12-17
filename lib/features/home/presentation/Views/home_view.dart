import 'package:material_ui/material_ui.dart';
import 'package:notes_app/features/home/presentation/Widgets/custim_buttom_sheet_content.dart';
import 'package:notes_app/features/home/presentation/Widgets/custom_app_bar.dart';
import 'package:notes_app/features/home/presentation/Widgets/custom_note_view_item.dart';
// import 'package:notes_app/features/home/presentation/helper/show_botom_sheet.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 70, 65, 65),
        onPressed: () {
          showModalBottomSheet(
    backgroundColor: const Color.fromARGB(255, 85, 79, 79),
    context: context,
    builder: (context) {
      return AddNewNodesSheet();
    },
  );
        },
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: .all(20),
        child: Column(children: const [CustomAppBar(), NotesListView()]),
      ),
    );
  }
}
