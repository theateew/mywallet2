import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final String id;
  final String userId;
  final String type; // 'income' or 'expense'
  final double amount;
  final String category;
  final String categoryIcon;
  final String description;
  final String paymentMethod;
  final DateTime date;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.category,
    this.categoryIcon = '💰',
    required this.description,
    this.paymentMethod = 'Tunai',
    required this.date,
    required this.createdAt,
  });

  // Convert Firestore document to TransactionModel
  factory TransactionModel.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return TransactionModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      type: data['type'] ?? '',
      amount: (data['amount'] ?? 0).toDouble(),
      category: data['category'] ?? '',
      categoryIcon: data['categoryIcon'] ?? '💰',
      description: data['description'] ?? '',
      paymentMethod: data['paymentMethod'] ?? 'Tunai',
      date: (data['date'] as Timestamp).toDate(),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // Convert TransactionModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'type': type,
      'amount': amount,
      'category': category,
      'categoryIcon': categoryIcon,
      'description': description,
      'paymentMethod': paymentMethod,
      'date': Timestamp.fromDate(date),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}