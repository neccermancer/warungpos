import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warungpos/colors.dart';
import 'package:warungpos/components/components.dart';
import 'package:warungpos/extensions/currency_extension.dart';
import 'package:warungpos/models/product_model.dart';
import 'package:warungpos/pages/add_edit_product.dart';

class CardProduct extends StatefulWidget {
  const CardProduct({
    super.key,
    this.isProductPage = false,
    required this.data,
  });

  final bool isProductPage;
  final ProductModel data;

  @override
  State<CardProduct> createState() => _CardProductState();
}

class _CardProductState extends State<CardProduct> {
  int qty = 0;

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
                child: Image.asset(widget.data.image, fit: BoxFit.cover),
              ),
            ),
          ),

          //SizedBox(height: 2),
          RegularText(
            text: widget.data.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
          //SizedBox(height: 2),
          SubtitleText(
            text: '${widget.data.price.toCurrency} / ${widget.data.unit}',
          ),
          //SizedBox(height: 2),
          widget.isProductPage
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
                                builder: (_) => AddEditProductPage(
                                  product: widget.data.name,
                                ),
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
              : qty > 0
              ? Container(
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: .3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size(40, 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            qty = qty - 1;
                          });
                        },
                        child: Icon(LucideIcons.minus, size: 16),
                      ),
                      Expanded(
                        child: SubtitleText(
                          text: '$qty',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size(40, 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            qty = qty + 1;
                          });
                        },
                        child: Icon(LucideIcons.plus, size: 16),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        qty++;
                      });
                    },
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
