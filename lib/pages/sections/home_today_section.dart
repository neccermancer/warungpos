part of '../home.dart';

class _HomeTodaySection extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 12,
        children: [
          Row(
            spacing: 4,
            children: [
              Expanded(child: SubtitleText(text: 'Today Order')),
              RegularText(text: '24 Orders'),
            ],
          ),
          Row(
            spacing: 12,
            children: [
              _buildCard(
                color: AppColors.warning,
                title: '3',
                subtitle: 'Waiting',
              ),
              _buildCard(
                color: AppColors.primary,
                title: '5',
                subtitle: 'Processing',
              ),
              _buildCard(
                color: AppColors.success,
                title: '16',
                subtitle: 'Completed',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            SubtitleText(text: title, color: color),
            RegularText(text: subtitle, size: 12, color: color),
          ],
        ),
      ),
    );
  }
}
