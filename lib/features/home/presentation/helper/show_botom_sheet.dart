import 'package:material_ui/material_ui.dart';
import 'package:notes_app/features/home/presentation/Widgets/custim_buttom_sheet_content.dart';

Future<dynamic> addNewNodes(BuildContext context) {
  return showModalBottomSheet(
    backgroundColor: const Color.fromARGB(255, 85, 79, 79),
    context: context,
    builder: (context) {
      return AddNewNodesSheet();
    },
  );
}
