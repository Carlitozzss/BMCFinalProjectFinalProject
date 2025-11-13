import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrderCard extends StatelessWidget {
  final Map<String, dynamic> orderData;

  const OrderCard({super.key, required this.orderData});

  @override
  Widget build(BuildContext context) {
    // Safely cast and format timestamp
    final Timestamp? timestamp = orderData['createdAt'] is Timestamp
        ? orderData['createdAt'] as Timestamp
        : null;

    final String formattedDate = timestamp != null
        ? DateFormat('MM/dd/yyyy - hh:mm a').format(timestamp.toDate())
        : 'Date not available';

    // Safely parse totalPrice
    final double totalPrice = orderData['totalPrice'] is num
        ? (orderData['totalPrice'] as num).toDouble()
        : 0.0;

    // Safely parse itemCount
    final int itemCount = orderData['itemCount'] is int
        ? orderData['itemCount'] as int
        : 0;

    // Safely parse status
    final String status = orderData['status']?.toString() ?? 'Unknown';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListTile(
          title: Text(
            'Total: ₱${totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          subtitle: Text(
            'Items: $itemCount\nStatus: $status',
          ),
          trailing: Text(
            formattedDate,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          isThreeLine: true,
        ),
      ),
    );
  }
}