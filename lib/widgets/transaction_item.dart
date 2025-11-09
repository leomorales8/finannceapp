import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    const Color lightBlue = Color(0xFF42A5F5); 

    return Card(
      color: Colors.white, 
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: ListTile(
        leading: const Icon(
          Icons.attach_money,
          color: lightBlue, 
          size: 28,
        ),
        title: Text(
          transaction.title,
          style: const TextStyle(
            color: lightBlue, 
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          transaction.category,
          style: const TextStyle(
            color: Color(0xFF64B5F6),
          ),
        ),
        trailing: Text(
          transaction.amount,
          style: TextStyle(
            color: transaction.amount.startsWith('-')
                ? Colors.red 
                : Colors.green, 
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
