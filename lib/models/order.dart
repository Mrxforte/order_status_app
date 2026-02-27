class Order {
  final int orderId;
  final String status;
  final String? paymentUrl;
  final DateTime? date;

  Order({
    required this.orderId,
    required this.status,
    this.paymentUrl,
    this.date,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['order_id'] as int,
      status: json['status'] as String,
      paymentUrl: json['payment_url'] as String?,
      date: json['date'] != null ? DateTime.tryParse(json['date']) : null,
    );
  }
}
