import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class AppState extends ChangeNotifier {
  static final AppState instance = AppState._internal();
  AppState._internal();

  bool isLoggedIn = false;
  String? userId;
  String? email;
  final _uuid = const Uuid();

  List<Map<String, dynamic>> flights = [];
  List<Map<String, dynamic>> offers = [];
  List<Map<String, dynamic>> requests = [];
  List<Map<String, dynamic>> transactions = [];

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    email = prefs.getString('email');
    userId = prefs.getString('userId');
    notifyListeners();
  }

  Future<void> login(String emailInput) async {
    final prefs = await SharedPreferences.getInstance();
    email = emailInput;
    userId ??= _uuid.v4();
    isLoggedIn = true;
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('email', email!);
    await prefs.setString('userId', userId!);
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn = false;
    await prefs.setBool('isLoggedIn', false);
    notifyListeners();
  }

  void addFlight(Map<String, dynamic> flight) {
    flights.add(flight);
    notifyListeners();
  }

  void addOffer(Map<String, dynamic> offer) {
    offers.add(offer);
    notifyListeners();
  }

  void addRequest(Map<String, dynamic> request) {
    requests.add(request);
    notifyListeners();
  }

  void addTransaction(Map<String, dynamic> txn) {
    transactions.add(txn);
    notifyListeners();
  }
}
