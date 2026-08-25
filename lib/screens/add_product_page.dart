import 'package:flutter/material.dart';
import 'package:product_collection/controllers/product_controller.dart';
import 'package:product_collection/models/model.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  ProductController productController = ProductController();
  TextEditingController productNameController = TextEditingController();
  TextEditingController productCodeController = TextEditingController();
  TextEditingController imageUrlController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController unitPriceController = TextEditingController();
  TextEditingController totalPriceController = TextEditingController();

  Future<void> addProduct() async {
    bool result = await productController.createProduct(
      Data(
        productName: productNameController.text,
        productCode: int.parse(productCodeController.text),
        img: imageUrlController.text,
        qty: int.parse(quantityController.text),
        unitPrice: int.parse(unitPriceController.text),
        totalPrice: int.parse(totalPriceController.text),
      ),
    );
    if (result == true) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Product add Failed...!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Add Products',
          style: TextStyle(fontWeight: FontWeight(900), fontSize: 26),
        ),
        backgroundColor: Colors.amberAccent,
        foregroundColor: Colors.blue,
        elevation: 5,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(15),
          child: Column(
            children: [
              TextField(
                controller: productNameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Product Name',
                ),
              ),
              SizedBox(height: 5,),
              TextField(
                controller: productCodeController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Product Code',
                ),
              ),
              SizedBox(height: 5,),

              TextField(
                controller: imageUrlController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Image url',
                ),
              ),
              SizedBox(height: 5,),

              TextField(
                controller: quantityController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Quantity',
                ),
              ),
              SizedBox(height: 5,),

              TextField(
                controller: unitPriceController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Unit Price',
                ),
              ),
              SizedBox(height: 5,),

              TextField(
                controller: totalPriceController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Total Price',
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue
                  ),
                  onPressed: () async{
                   await addProduct();
                  },
                  child: Text('Add Product', style: TextStyle(fontSize: 18,color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
