import 'package:material_ui/material_ui.dart';

class CustomTextField extends StatelessWidget {
  final Function(String) onChanged;
  final String hintText;
  final int minSize, maxSize;
  const new({
    super.key,
    required this.onChanged,
    required this.hintText,
    this.minSize = 1,
    this.maxSize = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      minLines: minSize,
      maxLines: maxSize,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.black),
        border: OutlineInputBorder(),
      ),
    );
  }
}
