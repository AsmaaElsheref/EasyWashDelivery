class AppConstants {
  static const String appName = 'Laundry Delivery Partner';
  static const String defaultLanguage = 'ar';

  // Shared Preferences Keys
  static const String prefIsDarkMode = 'is_dark_mode';
  static const String prefLanguage = 'language';
  static const String prefIsLoggedIn = 'is_logged_in';
  static const String prefUserData = 'user_data';
  static const String prefRememberMe = 'remember_me';

  // API Endpoints (مثال)
  static const String baseUrl = 'https://api.example.com';
  static const String loginEndpoint = '/api/delivery/login';
  static const String registerEndpoint = '/api/delivery/register';
  static const String ordersEndpoint = '/api/delivery/orders';
  static const String updateOrderStatus = '/api/delivery/order/status';

  // Order Statuses
  static const String statusPending = 'pending';
  static const String statusAccepted = 'accepted';
  static const String statusPickedUp = 'picked_up';
  static const String statusAtLaundry = 'at_laundry';
  static const String statusReady = 'ready';
  static const String statusOnDelivery = 'on_delivery';
  static const String statusDelivered = 'delivered';
  static const String statusCancelled = 'cancelled';

  // Order Types
  static const String typePickup = 'pickup';
  static const String typeDelivery = 'delivery';
}