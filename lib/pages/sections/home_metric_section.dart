part of '../home.dart';

class _HomeMetricSection extends StatelessWidget {
  const _HomeMetricSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Column(
        spacing: 4,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Row(
                spacing: 16,
                children: [
                  Expanded(child: _buildLabel('Total Sales')),
                  RegularText.semiBold('All Time', size: 12),
                ],
              ),
              HeadingText(text: 'RM 300.00', size: 20),
            ],
          ),
          Divider(),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    _buildLabel('Transaction'),
                    SubtitleText(text: '300.00'),
                  ],
                ),
              ),
              SizedBox(height: 42, child: VerticalDivider()),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    _buildLabel('Product'),
                    SubtitleText(text: '654'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  RegularText _buildLabel(String text) => RegularText(text: text, size: 12);
}
