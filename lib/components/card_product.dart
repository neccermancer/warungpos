import 'package:material_ui/material_ui.dart';
import 'package:warungpos/colors.dart';
import 'package:warungpos/components/components.dart';
import 'package:warungpos/extensions/currency_extension.dart';
import 'package:warungpos/models/product_model.dart';
import 'package:warungpos/pages/add_edit_product.dart';

class CardProduct extends StatelessWidget {
  const CardProduct({
    super.key,
    this.isProductPage = false,
    required this.data,
  });

  final bool isProductPage;
  final ProductModel data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.secondary.withValues(alpha: .3),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(data.image, fit: BoxFit.cover),
              ),
            ),
          ),

          //SizedBox(height: 2),
          RegularText(
            text: data.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
          //SizedBox(height: 2),
          SubtitleText(text: '${data.price.toCurrency} / ${data.unit}'),
          //SizedBox(height: 2),
          isProductPage
              ? SizedBox(
                  height: 32,
                  child: Row(
                    spacing: 12,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.danger,
                            //foregroundColor: AppColors.white,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text('Remove', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AddEditProductPage(product: data.name),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            //backgroundColor: AppColors.primary,
                            //foregroundColor: AppColors.white,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text('Edit', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      //backgroundColor: AppColors.primary,
                      //foregroundColor: AppColors.white,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Add to Cart', style: TextStyle(fontSize: 12)),
                  ),
                ),
        ],
      ),
    );
  }
}
