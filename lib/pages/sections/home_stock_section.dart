part of '../home.dart';

class _HomeStockSection extends StatelessWidget {
  const _HomeStockSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 4,
            children: [
              Expanded(child: SubtitleText(text: 'Stock health')),
              RegularText(text: 'Manage products', color: AppColors.primary),
            ],
          ),
          RegularText(text: 'Monitor availability of 654 products', size: 12),
          Row(
            spacing: 12,
            children: [
              _buildCard(
                value: '6 items running low',
                color: AppColors.warning,
              ),
              _buildCard(
                value: '2 items out of stock',
                color: AppColors.danger,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required String value, required Color color}) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: RegularText.semiBold(value, color: color),
      ),
    );
  }
}
