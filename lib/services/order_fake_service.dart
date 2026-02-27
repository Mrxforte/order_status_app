import '../models/order.dart';
import '../exceptions/api_exception.dart';
import 'dart:async';

class OrderFakeService {
  final List<Order> _orders = [];

  Future<Order> createOrder(int userId, int serviceId) async {
    await Future.delayed(const Duration(seconds: 2)); // Симуляция задержки
    if (userId > 0 && serviceId > 0) {
      final order = Order(
        orderId: DateTime.now().millisecondsSinceEpoch % 100000,
        status: 'created',
        paymentUrl: 'https://pay.example.com/${userId}_${serviceId}',
      );
      _orders.insert(0, order);
      return order;
    } else {
      throw ApiException('Некорректные данные заказа');
    }
  }

  List<Order> getOrders() => List.unmodifiable(_orders);
}
