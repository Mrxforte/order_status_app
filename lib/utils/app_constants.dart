import 'package:flutter/material.dart';

class AppStrings {
  static const createOrder = 'Создать заказ';
  static const useFakeApi = 'Использовать фейковый API';
  static const orderCreated = 'Заказ создан! ID: ';
  static const status = 'Статус: ';
  static const paymentLink = 'Ссылка на оплату: ';
  static const orderList = 'Список заказов';
  static const noOrders = 'Нет заказов';
  static const error = 'Ошибка';
  static const order = 'Order #';
}

class AppColors {
  static const primary = Colors.blue;
  static const cardBg = Colors.white;
  static const chipBg = Colors.blue;
  static const chipText = Colors.white;
  static const errorText = Colors.red;
  static const linkText = Colors.blue;
  static const iconGrey = Colors.grey;
  static const noOrdersText = Colors.grey;
}

class AppTheme {
  static ThemeData get theme => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.cardBg,
    appBarTheme: const AppBarTheme(color: AppColors.primary, centerTitle: true),
    chipTheme: const ChipThemeData(
      backgroundColor: AppColors.chipBg,
      labelStyle: TextStyle(color: AppColors.chipText),
    ),
  );
}
