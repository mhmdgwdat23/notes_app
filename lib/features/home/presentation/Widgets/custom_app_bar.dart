import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text("Notes", style: TextStyle(color: Colors.white, fontSize: 40)),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(17),
            borderRadius: .circular(16),
          ),
          child: Icon(Icons.search, color: Colors.white, size: 27),
        ),
      ],
    );
  }
}
