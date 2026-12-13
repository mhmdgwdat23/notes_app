import 'package:material_ui/material_ui.dart';
import 'package:notes_app/Features/HOME/presentation/Views/home_view.dart';

// import 'package:notes_app/features/Home/Presentation/Views/home_view.dart';

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      home: const HomeView(),
    );
  }
}
