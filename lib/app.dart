import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
// import 'package:notes_app/Features/HOME/presentation/Cubit/notes_home_cubit.dart';
// import 'package:notes_app/Features/HOME/presentation/Views/home_view.dart';
import 'package:notes_app/features/home/presentation/Cubit/notes_home_cubit.dart';
import 'package:notes_app/features/home/presentation/Views/home_view.dart';

// import 'package:notes_app/features/Home/Presentation/Views/home_view.dart';

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesHomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(brightness: .dark),
        //title: 'Notes App',
        home: const HomeView(),
      ),
    );
  }
}
