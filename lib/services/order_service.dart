import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../models/order.dart';
import '../exceptions/api_exception.dart';

class OrderService {
  Future<Order> createOrder(int userId, int serviceId) async {
    final url = Uri.parse(
      'https://console.firebase.google.com/project/orders-c1f47/database/orders-c1f47-default-rtdb/data/~2F/api/orders',
    ); // Замените на ваш URL
    try {
      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'userId': userId, 'serviceId': serviceId}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Order.fromJson(data);
      } else if (response.statusCode >= 400) {
        final data = jsonDecode(response.body);
        throw ApiException(data['message'] ?? 'Unknown error');
      } else {
        throw ApiException('Unexpected server response');
      }
    } on SocketException {
      throw ApiException('Нет подключения к интернету');
    } on http.ClientException {
      throw ApiException('Ошибка соединения с сервером');
    } on FormatException {
      throw ApiException('Ошибка формата ответа');
    } on TimeoutException {
      throw ApiException('Превышено время ожидания');
    }
  }
}
