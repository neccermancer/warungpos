import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warungpos/colors.dart';
import 'package:warungpos/components/components.dart';

part 'sections/home_metric_section.dart';
part 'sections/home_order_section.dart';
part 'sections/home_quick_section.dart';
part 'sections/home_stock_section.dart';
part 'sections/home_today_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 12,
          children: [
            CircleAvatar(
              foregroundImage: AssetImage('assets/images/male_avatar_01.png'),
              backgroundColor: Colors.transparent,
            ),
            RegularText.semiBold('Hi, Zairul!'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(onPressed: () {}, icon: Icon(LucideIcons.bell)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            _HomeMetricSection(),
            _HomeQuickSection(),
            RegularText.semiBold('Store Overview'),
            _HomeTodaySection(),
            _HomeStockSection(),
            _HomeOrderSection(),
          ],
        ),
      ),
    );
  }
}
