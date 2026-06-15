import 'package:flutter/material.dart';
import 'package:pocketo/domain/entities/create_transaction.dart';
import 'package:pocketo/domain/entities/transaction.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TransactionRepository {
  TransactionRepository(this.client);

  final SupabaseClient client;

  Future<void> create(CreateTransactionRequest request) async {
    final user = client.auth.currentUser;

    if (user == null) {
      throw Exception('User not found');
    }

    await client.from('transactions').insert({
      'wallet_id': request.walletId,

      'type': request.type,

      'amount': request.amount,

      'category_id': request.categoryId,

      'title': request.title,

      'note': request.note,

      'transaction_date': request.transactionDate.toIso8601String(),

      'created_by': user.id,
    });
  }

  Future<List<WalletTransaction>> getTransactions(String walletId) async {
    final response = await client
        .from('transactions')
        .select()
        .eq('wallet_id', walletId)
        .order('transaction_date', ascending: false);

    return response.map((json) => WalletTransaction.fromJson(json)).toList();
  }

  Stream<List<WalletTransaction>> watchTransactions(String walletId) {
    return client
        .from('transactions')
        .stream(primaryKey: ['id'])
        .eq('wallet_id', walletId)
        .limit(5)
        .order('transaction_date', ascending: false)
        .map((rows) {
          debugPrint('Realtime rows : ${rows.length}');

          return rows.map(WalletTransaction.fromJson).toList();
        });
  }

  Stream<double> watchBalance(String walletId) {
    return client
        .from('transactions')
        .stream(primaryKey: ['id'])
        .eq('wallet_id', walletId)
        .order('transaction_date', ascending: false)
        .map((rows) {
          debugPrint('Realtime rows : ${rows.length}');

          double balance = 0;
          for (var row in rows) {
            if (row['type'] == 'expense') {
              balance -= row['amount'];
            } else {
              balance += row['amount'];
            }
          }

          return balance;
        });
  }

  Future<void> test() async {
    final response = await client.from('transactions').select();

    debugPrint(response.toString());
  }
}
