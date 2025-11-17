class ApiEndPoints {
  // base URL
  static const String baseUrl = 'https://codingarabic.online/api';

  // Authuntcation
  static const String register = '/register';
  static const String login = '/login';

  // Home
  static const String getSlider = '/sliders';
  static const String productsBestseller = '/products-bestseller';
  static const String getAllProducts = '/products';

  // Wishlist
  static const String getWishlist = '/wishlist';
  static const String addToWishlist = '/add-to-wishlist';
  static const String removeFromWishlist = '/remove-from-wishlist';

  // Cart

  static const String getcart = '/cart';
  static const String addTocart = '/add-to-cart';
  static const String removeFromcart = '/remove-from-cart';
  static const String updatecart = '/update-cart';

  // checkout

  static const String checkout = "/checkout";
  static const String placeOrder = "/place-order";

  // governorates
  static const String getGovernments = "/governorates";
}
