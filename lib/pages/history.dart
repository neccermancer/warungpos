import 'package:material_ui/material_ui.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Row(spacing: 12, children: [Text('History')])),
    );
  }
}
