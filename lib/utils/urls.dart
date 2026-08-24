class Urls {
  static String baseUrl = 'https://crud-api-ostad-live.onrender.com/api/v1';
  static String readProduct = '$baseUrl/ReadProduct';
  static String createProduct = '$baseUrl/CreateProduct';

  static String updateProduct(String productId) =>
      '$baseUrl/UpdateProduct/$productId';

  static String deleteProduct(String productId) =>
      '$baseUrl/DeleteProduct/$productId';
}
