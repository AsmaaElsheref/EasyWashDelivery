import 'dart:ui';

import 'package:flutter/material.dart';

class Order {
  final String id;
  final String customerName;
  final String customerAddress;
  final String pickupTime;
  final String status;
  final double amount;
  final int items;
  final String type;
  final String phone;
  final DateTime orderDate;
  final String? notes;
  final List<OrderItem> orderItems;

  const Order({
    required this.id,
    required this.customerName,
    required this.customerAddress,
    required this.pickupTime,
    required this.status,
    required this.amount,
    required this.items,
    required this.type,
    required this.phone,
    required this.orderDate,
    this.notes,
    required this.orderItems,
  });

  // Constructor مع قيم افتراضية لجعل إنشاء الكائنات أسهل
  factory Order.sample({
    required String id,
    required String customerName,
    required String customerAddress,
    required String pickupTime,
    required String status,
    required double amount,
    required int items,
    required String type,
  }) {
    return Order(
      id: id,
      customerName: customerName,
      customerAddress: customerAddress,
      pickupTime: pickupTime,
      status: status,
      amount: amount,
      items: items,
      type: type,
      phone: '0500000000', // قيمة افتراضية
      orderDate: DateTime.now(),
      notes: null,
      orderItems: [], // قائمة فارغة افتراضياً
    );
  }

  // نسخة من الـ Order مع تحديث الحالة
  Order copyWith({
    String? id,
    String? customerName,
    String? customerAddress,
    String? pickupTime,
    String? status,
    double? amount,
    int? items,
    String? type,
    String? phone,
    DateTime? orderDate,
    String? notes,
    List<OrderItem>? orderItems,
  }) {
    return Order(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerAddress: customerAddress ?? this.customerAddress,
      pickupTime: pickupTime ?? this.pickupTime,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      items: items ?? this.items,
      type: type ?? this.type,
      phone: phone ?? this.phone,
      orderDate: orderDate ?? this.orderDate,
      notes: notes ?? this.notes,
      orderItems: orderItems ?? this.orderItems,
    );
  }

  // تحويل إلى Map (مفيد لـ JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerName': customerName,
      'customerAddress': customerAddress,
      'pickupTime': pickupTime,
      'status': status,
      'amount': amount,
      'items': items,
      'type': type,
      'phone': phone,
      'orderDate': orderDate.toIso8601String(),
      'notes': notes,
      'orderItems': orderItems.map((item) => item.toJson()).toList(),
    };
  }

  // إنشاء من Map (مفيد لـ JSON)
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      customerAddress: json['customerAddress'] as String? ?? '',
      pickupTime: json['pickupTime'] as String? ?? '',
      status: json['status'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      items: (json['items'] as num?)?.toInt() ?? 0,
      type: json['type'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      orderDate: json['orderDate'] != null
          ? DateTime.parse(json['orderDate'] as String)
          : DateTime.now(),
      notes: json['notes'] as String?,
      orderItems: (json['orderItems'] as List<dynamic>?)
          ?.map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  // جلب لون حسب الحالة
  Color getStatusColor() {
    switch (status.toLowerCase()) {
      case 'معلقة':
      case 'pending':
        return Colors.orange;
      case 'قيد التوصيل':
      case 'in_delivery':
        return Colors.blue;
      case 'جاهزة':
      case 'ready':
        return Colors.green;
      case 'مكتملة':
      case 'completed':
        return const Color(0xFF0274C6);
      case 'ملغاة':
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // جلب أيقونة حسب الحالة
  IconData getStatusIcon() {
    switch (status.toLowerCase()) {
      case 'معلقة':
      case 'pending':
        return Icons.access_time;
      case 'قيد التوصيل':
      case 'in_delivery':
        return Icons.directions_car;
      case 'جاهزة':
      case 'ready':
        return Icons.check_circle;
      case 'مكتملة':
      case 'completed':
        return Icons.done_all;
      case 'ملغاة':
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  // جلب لون حسب النوع
  Color getTypeColor() {
    switch (type.toLowerCase()) {
      case 'استلام':
      case 'pickup':
        return const Color(0xFF0274C6);
      case 'توصيل':
      case 'delivery':
        return const Color(0xFF55D0DF);
      default:
        return Colors.grey;
    }
  }
}

class OrderItem {
  final String id;
  final String name;
  final int quantity;
  final double price;
  final String category;

  const OrderItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    required this.category,
  });

  // تحويل إلى Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'category': category,
    };
  }

  // إنشاء من Map
  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] as String? ?? '',
    );
  }
}

// نموذج لمندوب التوصيل
class DeliveryPerson {
  final String id;
  final String name;
  final String phone;
  final String email;
  final double rating;
  final int totalOrders;
  final double totalEarnings;
  final String vehicleType;
  final String vehicleNumber;
  final bool isOnline;

  const DeliveryPerson({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.rating,
    required this.totalOrders,
    required this.totalEarnings,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.isOnline,
  });

  factory DeliveryPerson.sample() {
    return DeliveryPerson(
      id: '1',
      name: 'محمد علي',
      phone: '0501234567',
      email: 'mohammed@example.com',
      rating: 4.8,
      totalOrders: 156,
      totalEarnings: 4850.75,
      vehicleType: 'سيارة صغيرة',
      vehicleNumber: 'أ ب ج 1234',
      isOnline: true,
    );
  }
}

// نموذج للإحصائيات
class Statistics {
  final int totalOrders;
  final int completedOrders;
  final int pendingOrders;
  final double todayEarnings;
  final double weeklyEarnings;
  final double monthlyEarnings;
  final double totalEarnings;
  final int workingHours;
  final double rating;

  const Statistics({
    required this.totalOrders,
    required this.completedOrders,
    required this.pendingOrders,
    required this.todayEarnings,
    required this.weeklyEarnings,
    required this.monthlyEarnings,
    required this.totalEarnings,
    required this.workingHours,
    required this.rating,
  });

  factory Statistics.sample() {
    return Statistics(
      totalOrders: 156,
      completedOrders: 142,
      pendingOrders: 14,
      todayEarnings: 285.50,
      weeklyEarnings: 1850.75,
      monthlyEarnings: 4250.25,
      totalEarnings: 4850.75,
      workingHours: 48,
      rating: 4.8,
    );
  }
}