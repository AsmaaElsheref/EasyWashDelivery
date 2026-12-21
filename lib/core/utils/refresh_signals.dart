import 'package:flutter/foundation.dart';

/// إشارات تحديث داخلية بين أجزاء تطبيق المندوب، حتى تظهر الطلبات الجديدة
/// (طلبات المنتجات المعتمدة من الأدمن مثلاً) في الرئيسية و«الطلبات النشطة»
/// دون أن يضطر المندوب للخروج من الشاشة والعودة إليها.
class DeliveryRefreshSignals {
  DeliveryRefreshSignals._();

  /// تُزاد القيمة عند وصول إشعار طلب منتجات جديد/معتمد.
  static final ValueNotifier<int> productOrders = ValueNotifier<int>(0);

  /// إشارة عامة لتحديث كل قوائم الطلبات (غسيل + منتجات).
  static final ValueNotifier<int> allOrders = ValueNotifier<int>(0);

  /// إشعار كل المستمعين بوجود طلب منتجات جديد.
  static void bumpProductOrders() {
    productOrders.value++;
    allOrders.value++;
  }

  /// إشعار كل المستمعين بتحديث قوائم الطلبات.
  static void bumpAllOrders() {
    allOrders.value++;
  }
}
