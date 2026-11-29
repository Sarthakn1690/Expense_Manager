import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/database_helper.dart';
import '../services/api_service.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];
  Map<String, dynamic> _apiSummary = {'total': 0.0, 'categories': {}};
  bool _isLoading = false;

  List<Expense> get expenses => _expenses;
  Map<String, dynamic> get apiSummary => _apiSummary;
  bool get isLoading => _isLoading;

  final ApiService _apiService = ApiService();

  Future<void> loadExpenses() async {
    _isLoading = true;
    notifyListeners();
    
    _expenses = await DatabaseHelper.instance.fetchExpenses();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addExpense(Expense expense) async {
    await DatabaseHelper.instance.insertExpense(expense);
    // Also try to send to backend for analytics
    await _apiService.sendExpenseToBackend(expense);
    
    await loadExpenses();
    await refreshSummary();
  }

  Future<void> refreshSummary() async {
    _apiSummary = await _apiService.fetchSummary();
    notifyListeners();
  }

  double get totalLocalExpense {
    return _expenses.fold(0, (sum, item) => sum + item.amount);
  }

  Map<String, double> get categoryBreakdown {
    Map<String, double> breakdown = {};
    for (var expense in _expenses) {
      breakdown[expense.category] = (breakdown[expense.category] ?? 0) + expense.amount;
    }
    return breakdown;
  }
}
