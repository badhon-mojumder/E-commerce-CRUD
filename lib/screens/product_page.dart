import 'package:flutter/material.dart';
import 'package:product_collection/controllers/product_controller.dart';
import 'package:product_collection/screens/add_product_page.dart';
import 'package:product_collection/screens/update_product_page.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  ProductController productController = ProductController();

  @override
  void initState() {
    super.initState();
    fetchProduct();
  }

  Future fetchProduct() async {
    await productController.getProduct();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Products',
          style: TextStyle(fontWeight: FontWeight(900), fontSize: 26),
        ),
        backgroundColor: Colors.amberAccent,
        foregroundColor: Colors.blue,
        elevation: 5,
      ),
      body: SafeArea(
        child: productController.products.isEmpty
            ? Center(
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(strokeWidth: 6),
                ),
              )
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  childAspectRatio: .50,
                ),
                itemCount: productController.products.length,
                itemBuilder: (context, index) {
                  final product = productController.products[index];
                  return Padding(
                    padding: EdgeInsetsGeometry.only(top: 5),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 180,
                          child: Image.network(product.img.toString()),
                        ),
                        SizedBox(height: 5),
                        Text(
                          product.productName.toString(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(900),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'code: ${product.productCode.toString()}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Quantity: ${product.qty.toString()}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                        SizedBox(height: 3),

                        Text(
                          'UnitPrice: ${product.unitPrice.toString()}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                        SizedBox(height: 3),

                        Text(
                          'TotalPrice: ${product.totalPrice.toString()}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        UpdateProductPage(product: product),
                                  ),
                                );
                                await fetchProduct();
                              },
                              icon: Icon(
                                Icons.edit,
                                color: Colors.deepOrange,
                                size: 30,
                              ),
                            ),

                            IconButton(
                              onPressed: () async {
                                bool result = await productController
                                    .deleteProduct(product.sId!);

                                if (result == true) {
                                  await fetchProduct();

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Product deleted successfully!',
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Product delete failed!'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              icon: Icon(
                                Icons.delete,
                                color: Colors.red,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.pink,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddProductPage()),
          );
          await fetchProduct();
        },
        child: Icon(Icons.add, size: 30),
      ),
    );
  }
}
