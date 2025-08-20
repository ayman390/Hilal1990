import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class AgreementPDFScreen extends StatelessWidget {
  const AgreementPDFScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Agreement Generator (PDF)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Tap the button to preview a simple legal agreement (MVP).'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                await Printing.layoutPdf(onLayout: (format) async {
                  final pdf = pw.Document();
                  pdf.addPage(pw.Page(build: (ctx) {
                    return pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('Luggage Share Agreement', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
                        pw.SizedBox(height: 8),
                        pw.Text('This is a simple MVP agreement between two parties to exchange baggage allowance.'),
                        pw.Text('• Rate: AED 40 per kg (MVP fixed price).'),
                        pw.Text('• Parties verify identity and comply with airline and customs rules.'),
                        pw.Text('• The platform is a facilitator and not liable for misuse.'),
                        pw.SizedBox(height: 12),
                        pw.Text('Signatures:'),
                        pw.SizedBox(height: 40),
                        pw.Text('Party A: ______________________'),
                        pw.SizedBox(height: 20),
                        pw.Text('Party B: ______________________'),
                        pw.SizedBox(height: 20),
                        pw.Text('Date: _________________________'),
                      ],
                    );
                  }));
                  return pdf.save();
                });
              },
              child: const Text('Preview Agreement PDF'),
            ),
          ],
        ),
      ),
    );
  }
}
