import 'package:flutter/material.dart';
import 'package:luggage_share_mvp/services/app_state.dart';

class MatchingScreen extends StatelessWidget {
  const MatchingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    // Very simple "matching": show pairs close in weight
    final matches = <Map<String, dynamic>>[];
    for (final o in state.offers) {
      for (final r in state.requests) {
        final ow = (o['weight'] as num).toDouble();
        final rw = (r['weight'] as num).toDouble();
        if ((ow - rw).abs() <= 5) {
          matches.add({'offer': o, 'request': r});
        }
      }
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Smart Match (MVP)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (matches.isEmpty) const Text('No matches yet. Add offers and requests.'),
              for (final m in matches)
                ListTile(
                  leading: const Icon(Icons.link),
                  title: Text('Offer: ${m['offer']['weight']} kg  ↔  Request: ${m['request']['weight']} kg'),
                  subtitle: Text('Offer by ${m['offer']['email']} • Request by ${m['request']['email']}'),
                  trailing: ElevatedButton(
                    onPressed: () {
                      AppState.instance.addTransaction({
                        'offerEmail': m['offer']['email'],
                        'requestEmail': m['request']['email'],
                        'weight': m['request']['weight'],
                        'amount': (m['request']['weight'] as num) * 40, // AED 40/kg (fixed MVP price)
                        'date': DateTime.now().toIso8601String(),
                      });
                    },
                    child: const Text('Connect'),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
