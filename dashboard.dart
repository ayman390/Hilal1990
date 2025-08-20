import 'package:flutter/material.dart';
import 'package:luggage_share_mvp/screens/flight_form.dart';
import 'package:luggage_share_mvp/screens/offers_requests.dart';
import 'package:luggage_share_mvp/screens/matching.dart';
import 'package:luggage_share_mvp/screens/wallet.dart';
import 'package:luggage_share_mvp/screens/transactions.dart';
import 'package:luggage_share_mvp/screens/agreement_pdf.dart';
import 'package:luggage_share_mvp/services/app_state.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _index = 0;
  final pages = const [
    FlightFormScreen(),
    OffersRequestsScreen(),
    MatchingScreen(),
    WalletScreen(),
    TransactionsScreen(),
    AgreementPDFScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final items = const [
      BottomNavigationBarItem(icon: Icon(Icons.flight_takeoff), label: 'Flight'),
      BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Offers'),
      BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Match'),
      BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
      BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
      BottomNavigationBarItem(icon: Icon(Icons.picture_as_pdf), label: 'Agreement'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Luggage Share'),
        actions: [
          IconButton(
            onPressed: () => AppState.instance.logout(),
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          )
        ],
      ),
      body: SafeArea(child: pages[_index]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: items,
        backgroundColor: Colors.white.withOpacity(0.1),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
