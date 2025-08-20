import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luggage_share_mvp/services/app_state.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txns = AppState.instance.transactions;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Transaction History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (txns.isEmpty) const Text('No transactions yet.'),
              for (final t in txns)
                ListTile(
                  leading: const Icon(Icons.receipt_long),
                  title: Text('AED ${(t['amount'] as num).toStringAsFixed(2)} for ${t['weight']} kg'),
                  subtitle: Text('Offer: ${t['offerEmail']} • Request: ${t['requestEmail']}'),
                  trailing: Text(DateFormat('yyyy-MM-dd').format(DateTime.parse(t['date']))),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
