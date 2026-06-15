import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pocketo/data/repositories/auth_repository.dart';
import 'package:pocketo/domain/entities/categories.dart';
import 'package:pocketo/domain/entities/transaction.dart';
import 'package:pocketo/model/model.dart';
import 'package:pocketo/pages/add_transaction.dart';
import 'package:pocketo/providers/categories_provider.dart';
import 'package:pocketo/providers/transaction_provider.dart';
import 'package:pocketo/theme/theme_color.dart';
import 'package:pocketo/widget/balance_card.dart';
import 'package:pocketo/widget/base_header.dart';
import 'package:pocketo/widget/calendar.dart';
import 'package:pocketo/widget/combine_card.dart';
import 'package:pocketo/widget/list_card.dart';
import 'package:pocketo/widget/pkt_icon.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final authRepository = AuthRepository(Supabase.instance.client);

  // final List<CalendarItem> calendar = [
  //   CalendarItem(day: 'Mon', date: '1', amount: 100),
  //   CalendarItem(day: 'Tue', date: '2', amount: 100),
  //   CalendarItem(day: 'Wed', date: '3', amount: 100, isActive: true),
  //   CalendarItem(day: 'Thu', date: '4', amount: 100),
  //   CalendarItem(day: 'Fri', date: '5', amount: 100),
  //   CalendarItem(day: 'Sat', date: '6', amount: 100),
  //   CalendarItem(day: 'Sun', date: '7', amount: 100),
  // ];

  void onAdd() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddTransactionPage()),
    );
  }

  void onLogout() {
    authRepository.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final transactions = ref.watch(transactionsProvider('2'));
    final balance = ref.watch(balanceProvider('2'));
    final categories = ref.watch(categoriesProvider);

    return Container(
      decoration: BoxDecoration(gradient: AppColor.pktGradientBackground),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: BaseHeader(),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              spacing: 10,
              children: [
                CombineCard(
                  children: [
                    BalanceCard(
                      balance: balance.when(
                        data: (data) => data,
                        error: (error, stackTrace) => 0.0,
                        loading: () => 0.0,
                      ),
                    ),
                    // Calendar(days: calendar),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    spacing: 12,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Recent Transactions',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: onLogout,
                            child: Text(
                              'View All',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      categories.when(
                        data: (cat) {
                          return transactions.when(
                            data: (data) => _listCardView(data, cat),
                            error: (error, stackTrace) =>
                                Text(error.toString()),
                            loading: () =>
                                Center(child: CircularProgressIndicator()),
                          );
                        },
                        error: (error, stackTrace) => Text(error.toString()),
                        loading: () =>
                            Center(child: CircularProgressIndicator()),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: GestureDetector(
          onTap: onAdd,
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColor.pktGradient,
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF000000).withValues(alpha: 0.3),
                  blurRadius: 24,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: PktIcon(icon: PktIcons.plus, size: 18),
          ),
        ),
      ),
    );
  }
}

Widget _listCardView(
  List<WalletTransaction> transactions,
  List<Categories> categories,
) {
  return ListCard(
    lists: transactions
        .map(
          (e) => Transaction(
            id: e.id.toString(),
            title: e.title,
            amount: e.amount,
            timestamp: e.transactionDate,
            type: e.type,
            category: categories.firstWhere((c) => c.id == e.categoryId).name,
          ),
        )
        .toList(),
  );
}
