import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warungpos/colors.dart';
import 'package:warungpos/components/components.dart';
import 'package:warungpos/pages/login.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile', style: TextStyle(color: AppColors.primary)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 32,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                CircleAvatar(
                  radius: 52,
                  backgroundColor: Colors.transparent,
                  foregroundImage: AssetImage(
                    'assets/images/male_avatar_01.png',
                  ),
                ),
                SubtitleText(text: 'Zairulhisyam', textAlign: TextAlign.center),
              ],
            ),
            //SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                buildTile(label: 'Update Profile'),
                Divider(height: 1),
                buildTile(label: 'Printer'),
                Divider(height: 1),
                buildTile(label: 'Language'),
                Divider(height: 1),
                buildTile(label: 'Application Info'),
                Divider(height: 1),
                buildTile(label: 'Customer Service'),
                Divider(height: 1),
              ],
            ),

            SizedBox(height: 4),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                  (_) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
              ),
              child: RegularText(
                text: 'Logout',
                color: AppColors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTile({required String label}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          spacing: 10,
          children: [
            Expanded(
              child: SubtitleText(text: label, weight: FontWeight.w500),
            ),
            Icon(LucideIcons.chevronRight, color: AppColors.secondary),
          ],
        ),
      ),
    );
  }
}
