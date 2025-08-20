import 'package:flutter/material.dart';
import 'package:luggage_share_mvp/services/app_state.dart';

class OffersRequestsScreen extends StatefulWidget {
  const OffersRequestsScreen({super.key});

  @override
  State<OffersRequestsScreen> createState() => _OffersRequestsScreenState();
}

class _OffersRequestsScreenState extends State<OffersRequestsScreen> {
  final _weight = TextEditingController();
  final _note = TextEditingController();
  bool isOffer = true;

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Create Offer/Request', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(children: [
                  ChoiceChip(label: const Text('Offer Weight'), selected: isOffer, onSelected: (_) => setState(() => isOffer = true)),
                  const SizedBox(width: 8),
                  ChoiceChip(label: const Text('Request Weight'), selected: !isOffer, onSelected: (_) => setState(() => isOffer = false)),
                ]),
                const SizedBox(height: 8),
                TextField(
                  controller: _weight, keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Weight (kg)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _note, maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Notes', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final data = {
                        'weight': double.tryParse(_weight.text) ?? 0,
                        'note': _note.text,
                        'email': state.email,
                      };
                      if (isOffer) {
                        state.addOffer(data);
                      } else {
                        state.addRequest(data);
                      }
                      setState(() {});
                    },
                    child: const Text('Save'),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 16),
          _card(child: _list('Offers', state.offers)),
          const SizedBox(height: 16),
          _card(child: _list('Requests', state.requests)),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(12),
    ),
    child: child,
  );

  Widget _list(String title, List<Map<String, dynamic>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        for (final e in items)
          ListTile(
            title: Text('${e['weight']} kg'),
            subtitle: Text(e['note'] ?? ''),
            trailing: Text(e['email'] ?? ''),
          ),
      ],
    );
  }
}
