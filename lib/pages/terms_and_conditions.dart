import 'package:material_ui/material_ui.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(spacing: 12, children: [Text('Terms & Condition')]),
      ),
    );
  }
}
