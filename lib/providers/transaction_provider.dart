import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../services/database_service.dart';

class TransactionProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  List<TransactionModel> _transactions = [];
  bool _isLoading = false;

  List<TransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;

  // Load transactions
  void loadTransactions(String userId) {
    _isLoading = true;
    notifyListeners();

    _dbService.getUserTransactions(userId).listen((transactions) {
      _transactions = transactions;
      _isLoading = false;
      notifyListeners();
    });
  }

  // Add transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    await _dbService.addTransaction(transaction);
    notifyListeners();
  }

  // Delete transaction
  Future<void> deleteTransaction(String transactionId) async {
    await _dbService.deleteTransaction(transactionId);
    notifyListeners();
  }

  // Update transaction
  Future<void> updateTransaction(TransactionModel transaction) async {
    await _dbService.updateTransaction(transaction);
    notifyListeners();
  }

  // Get summary
  Future<Map<String, double>> getSummary(String userId) async {
    return await _dbService.getSummary(userId);
  }
}