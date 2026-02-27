import 'package:flutter/material.dart';
import 'package:order_status_app/models/order.dart';
import 'package:provider/provider.dart';
import '../viewmodels/order_viewmodel.dart';
import '../utils/app_constants.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _OrderScreenRoot();
  }
}

class _OrderScreenRoot extends StatefulWidget {
  @override
  State<_OrderScreenRoot> createState() => _OrderScreenRootState();
}

class _OrderScreenRootState extends State<_OrderScreenRoot> {
  bool useFake = true;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OrderViewModel(useFake: useFake),
      child: Scaffold(
        appBar: AppBar(title: const Text(AppStrings.createOrder), centerTitle: true),
        body: Column(
          children: [
            SwitchListTile(
              title: const Text(AppStrings.useFakeApi),
              value: useFake,
              onChanged: (val) {
                setState(() => useFake = val);
              },
            ),
            Flexible(child: _OrderScreenBody()),
          ],
        ),
      ),
    );
  }
}

class _OrderScreenBody extends StatelessWidget {
  // ignore: unused_element_parameter
  const _OrderScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OrderViewModel>();
    final state = viewModel.state;
    final userId = 1;
    final serviceId = 1;
    final orders = viewModel.orders;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state == OrderState.loading)
              const Center(child: CircularProgressIndicator()),
            if (state == OrderState.error)
              Column(
                children: [
                  Text(
                    viewModel.errorMessage ?? AppStrings.error,
                    style: const TextStyle(color: AppColors.errorText),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            if (state == OrderState.success && viewModel.order != null)
              Column(
                children: [
                  Text(
                    '${AppStrings.orderCreated}${viewModel.order!.orderId}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('${AppStrings.status}${viewModel.order!.status}'),
                  if (viewModel.order!.paymentUrl != null)
                    Text('${AppStrings.paymentLink}${viewModel.order!.paymentUrl}'),
                  const SizedBox(height: 16),
                ],
              ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: state == OrderState.loading
                  ? null
                  : () => viewModel.submitOrder(userId, serviceId),
              child: const Text(AppStrings.createOrder),
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.orderList,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...orders.map((order) => _OrderCard(order: order)),
            if (orders.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Text(
                  AppStrings.noOrders,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.noOrdersText),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    // дата заказа
    String formattedDate = '';
    if (order.date != null) {
      formattedDate =
          '${order.date!.year}-${order.date!.month.toString().padLeft(2, '0')}-${order.date!.day.toString().padLeft(2, '0')}';
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      color: AppColors.cardBg,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.shopping_bag,
                  color: AppColors.primary,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  '${AppStrings.order}${order.orderId}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const Spacer(),
                Chip(
                  label: Text(
                    formattedDate,
                    style: const TextStyle(color: AppColors.chipText),
                  ),
                  backgroundColor: AppColors.chipBg,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (order.paymentUrl != null)
              Row(
                children: [
                  const Icon(Icons.link, size: 18, color: AppColors.iconGrey),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      order.paymentUrl ?? '',
                      style: const TextStyle(color: AppColors.linkText),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
