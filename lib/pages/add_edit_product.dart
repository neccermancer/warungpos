import 'package:material_ui/material_ui.dart';
import 'package:warungpos/components/regular_form_input.dart';

class AddEditProductPage extends StatefulWidget {
  const AddEditProductPage({super.key, this.product});

  final String? product;

  @override
  State<AddEditProductPage> createState() => _AddEditProductPageState();
}

class _AddEditProductPageState extends State<AddEditProductPage> {
  final nameController = TextEditingController();
  final descController = TextEditingController();
  final priceController = TextEditingController();
  final unitController = TextEditingController();
  final discountController = TextEditingController();
  final skuController = TextEditingController();
  final stockController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.product != null) {
      setState(() {
        nameController.text = widget.product ?? '';
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    priceController.dispose();
    unitController.dispose();
    discountController.dispose();
    skuController.dispose();
    stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Product' : 'Add Product')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          spacing: 12,
          children: [
            RegularFormInput(
              label: 'Product Name',
              controller: nameController,
              hintText: 'Enter Product Name',
            ),
            RegularFormInput(
              label: 'Description',
              controller: descController,
              hintText: 'Enter Product Description',
              minLines: 2,
              maxLines: 4,
              maxLength: 200,
            ),
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: RegularFormInput(
                    label: 'Regular Price',
                    controller: priceController,
                    hintText: 'RM 0.00',
                    keyboardType: TextInputType.number,
                  ),
                ),
                Expanded(
                  child: RegularFormInput(
                    label: 'Unit',
                    controller: unitController,
                    hintText: 'Pcs',
                  ),
                ),
              ],
            ),
            RegularFormInput(
              label: 'Discount Price',
              controller: discountController,
              hintText: 'RM 0.00',
              keyboardType: TextInputType.number,
            ),
            RegularFormInput(
              label: 'SKU (Stock Keeping Unit)',
              controller: skuController,
              hintText: 'SKU (Stock Keeping Unit)',
            ),
            RegularFormInput(
              label: 'Total Stock',
              controller: stockController,
              hintText: '0',
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ElevatedButton(onPressed: () {}, child: Text('Save Product')),
        ),
      ),
    );
  }
}
