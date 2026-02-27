import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../services/order_service.dart';
import '../services/order_fake_service.dart';
import '../exceptions/api_exception.dart';

enum OrderState { initial, loading, success, error }

class OrderViewModel extends ChangeNotifier {
  List<Order> get orders {
    if (_orderService is OrderFakeService) {
      return _orderService.getOrders();
    }
    // Для реального сервиса можно реализовать получение списка
    return [];
  }

  final dynamic _orderService;
  OrderState state = OrderState.initial;
  String? errorMessage;
  Order? order;

  OrderViewModel({bool useFake = false})
    : _orderService = useFake ? OrderFakeService() : OrderService();

  Future<void> submitOrder(int userId, int serviceId) async {
    state = OrderState.loading;
    errorMessage = null;
    order = null;
    notifyListeners();
    try {
      order = await _orderService.createOrder(userId, serviceId);
      state = OrderState.success;
    } catch (e) {
      state = OrderState.error;
      errorMessage = e is ApiException ? e.message : 'Неизвестная ошибка';
    }
    notifyListeners();
  }
}
