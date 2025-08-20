import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luggage_share_mvp/services/app_state.dart';

class FlightFormScreen extends StatefulWidget {
  const FlightFormScreen({super.key});

  @override
  State<FlightFormScreen> createState() => _FlightFormScreenState();
}

class _FlightFormScreenState extends State<FlightFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _from = TextEditingController();
  final _to = TextEditingController();
  final _flight = TextEditingController();
  final _weight = TextEditingController();
  DateTime? _date;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Flight Info Input', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _box('From', _from)),
                const SizedBox(width: 12),
                Expanded(child: _box('To', _to)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _box('Flight No.', _flight)),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final now = DateTime.now();
                      final picked = await showDatePicker(
                        context: context, firstDate: now, lastDate: now.add(const Duration(days: 365)), initialDate: now,
                      );
                      if (picked != null) setState(() => _date = picked);
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder()),
                      child: Text(_date == null ? 'Tap to choose' : DateFormat('yyyy-MM-dd').format(_date!)),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 12),
              _box('Weight (kg)', _weight, number: true),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      AppState.instance.addFlight({
                        'from': _from.text,
                        'to': _to.text,
                        'flight': _flight.text,
                        'date': _date?.toIso8601String(),
                        'weight': double.tryParse(_weight.text) ?? 0,
                      });
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Flight saved')));
                    }
                  },
                  child: const Text('Save Flight'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _box(String label, TextEditingController c, {bool number = false}) {
    return TextFormField(
      controller: c,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      keyboardType: number ? TextInputType.number : TextInputType.text,
      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
    );
  }
}
