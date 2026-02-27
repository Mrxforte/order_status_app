# 🚀 Order Status App

A simple Flutter app demonstrating **MVVM architecture** with **Provider** for state management. The app allows users to create an order via a REST API and handles loading, success, and error states.

---

## ✨ Features
- MVVM architecture
- Provider for state management
- REST API integration (POST `/api/orders`)
- Error handling with custom exceptions
- Loading indicator and retry logic
- Clean folder structure

---

## 📁 Project Structure
```
lib/
  models/
    order.dart
  services/
    order_service.dart
  viewmodels/
    order_viewmodel.dart
  views/
    order_screen.dart
  exceptions/
    api_exception.dart
  main.dart
```

---

## 🛠️ Getting Started

### Prerequisites
- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- Dart SDK

### Installation
1. Clone the repository or copy the project files.
2. Run `flutter pub get` to install dependencies.
3. Update the API endpoint in `lib/services/order_service.dart` to your backend URL.
4. Run the app:
   ```sh
   flutter run
   ```

---

## 📦 Dependencies
- [provider](https://pub.dev/packages/provider)
- [http](https://pub.dev/packages/http)

---

## 🧪 Debug Mode & Fake API

- Для тестирования и отладки приложение поддерживает фейковый API.
- В режиме fake API заказы создаются локально и отображаются в списке без обращения к серверу.
- На экране создания заказа есть переключатель "Использовать фейковый API".
- Включите этот режим для быстрой демонстрации и тестирования UI.
- В production-режиме используйте реальный REST API.

**Пример:**
- Fake API: заказы создаются мгновенно, данные не сохраняются на сервере.
- Real API: заказы отправляются на ваш backend по адресу `/api/orders`.

---

## 💡 How to Switch API

- Откройте экран создания заказа.
- Используйте переключатель в верхней части экрана:
  - 🟦 Включено: Fake API (debug/demo)
  - 🟩 Выключено: Real API (production)

---

## ⭐️ UI Features
- Красивая кнопка создания заказа
- Список заказов в виде карточек с датой, статусом и ссылкой
- Адаптивный дизайн для мобильных устройств

---

## 📡 API Contract
- **POST** `/api/orders`
  - **Request:**
    ```json
    { "userId": int, "serviceId": int }
    ```
  - **Success Response:**
    ```json
    { "order_id": int, "status": string, "payment_url": string|null }
    ```
  - **Error Response:**
    ```json
    { "message": string }
    ```

---

## 📝 License
MIT
