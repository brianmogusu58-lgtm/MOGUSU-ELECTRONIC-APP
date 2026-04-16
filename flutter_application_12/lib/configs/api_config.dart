class ApiConfig {
  static const String baseUrl = "http://localhost/electronics";

  static const String loginEndpoint = "/read.php";
  static const String signupEndpoint = "/create.php";

  // Products
  static const String getProductsEndpoint = "/get_products.php";
  static const String getProductDetailEndpoint = "/get_product_detail.php";

  // Cart
  static const String cartAddEndpoint = "/cart_add.php";
  static const String cartGetEndpoint = "/cart_get.php";
  static const String cartRemoveEndpoint = "/cart_remove.php";
  static const String cartUpdateEndpoint = "/cart_update.php";

  // Orders
  static const String checkoutEndpoint = "/checkout.php";
  static const String getOrdersEndpoint = "/get_orders.php";
}
