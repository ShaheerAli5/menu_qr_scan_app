import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/order_service.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = Provider.of<OrderService>(context).orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ExpansionTile(
                    title: Text('Order Total: \$${order.totalAmount.toStringAsFixed(2)}'),
                    subtitle: Text(DateFormat('dd MMM yyyy, hh:mm a').format(order.dateTime)),
                    children: order.items.map((item) {
                      return ListTile(
                        title: Text(item.foodItem.name),
                        trailing: Text('x${item.quantity}'),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
    );
  }
}
