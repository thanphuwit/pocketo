import 'package:pocketo/data/repositories/transaction_repository.dart';
import 'package:pocketo/domain/entities/create_transaction.dart';
import 'package:pocketo/domain/entities/transaction.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'transaction_provider.g.dart';

@riverpod
TransactionRepository transactionRepository(ref) {
  return TransactionRepository(Supabase.instance.client);
}

@riverpod
Stream<List<WalletTransaction>> transactions(Ref ref, String walletId) {
  return ref.watch(transactionRepositoryProvider).watchTransactions(walletId);
}

@riverpod
Stream<double> balance(Ref ref, String walletId) {
  return ref.watch(transactionRepositoryProvider).watchBalance(walletId);
}

@riverpod
class TransactionNotifier extends _$TransactionNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(CreateTransactionRequest request) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref.read(transactionRepositoryProvider).create(request);
    });
  }
}
