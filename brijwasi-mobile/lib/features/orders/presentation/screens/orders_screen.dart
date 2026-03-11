import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Theme.of(context).primaryColor,
            tabs: const [
              Tab(text: 'Current'),
              Tab(text: 'History'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                // Current Orders
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _OrderCard(
                      orderId: '#ORD001',
                      status: 'ON_THE_WAY',
                      statusLabel: 'On the way',
                      totalAmount: '₹349.00',
                      items: 2,
                      timestamp: 'Today at 02:30 PM',
                    ),
                    const SizedBox(height: 12),
                    _OrderCard(
                      orderId: '#ORD002',
                      status: 'PREPARING',
                      statusLabel: 'Preparing',
                      totalAmount: '₹299.00',
                      items: 1,
                      timestamp: 'Today at 01:15 PM',
                    ),
                  ],
                ),
                // Order History
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _OrderCard(
                      orderId: '#ORD003',
                      status: 'DELIVERED',
                      statusLabel: 'Delivered',
                      totalAmount: '₹199.00',
                      items: 3,
                      timestamp: 'Yesterday',
                    ),
                    const SizedBox(height: 12),
                    _OrderCard(
                      orderId: '#ORD004',
                      status: 'DELIVERED',
                      statusLabel: 'Delivered',
                      totalAmount: '₹449.00',
                      items: 4,
                      timestamp: '2 days ago',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final String orderId;
  final String status;
  final String statusLabel;
  final String totalAmount;
  final int items;
  final String timestamp;

  const _OrderCard({
    required this.orderId,
    required this.status,
    required this.statusLabel,
    required this.totalAmount,
    required this.items,
    required this.timestamp,
  });

  Color _getStatusColor() {
    switch (status) {
      case 'CONFIRMED':
        return Colors.blue;
      case 'PREPARING':
        return Colors.orange;
      case 'PACKED':
        return Colors.purple;
      case 'ON_THE_WAY':
        return Colors.green;
      case 'DELIVERED':
        return Colors.green;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      orderId,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      timestamp,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      color: _getStatusColor(),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$items items',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  totalAmount,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).primaryColor,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {},
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
