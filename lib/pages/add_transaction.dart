import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pocketo/domain/entities/categories.dart';
import 'package:pocketo/domain/entities/create_transaction.dart';
import 'package:pocketo/providers/categories_provider.dart';
import 'package:pocketo/providers/transaction_provider.dart';
import 'package:pocketo/theme/theme_color.dart';
import 'package:pocketo/widget/pkt_icon.dart';
import 'package:pocketo/widget/pkt_tab_switch.dart';

class AddTransactionPage extends ConsumerStatefulWidget {
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTransactionPageState();
}

class _AddTransactionPageState extends ConsumerState<AddTransactionPage> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  List<PktTab> tabs = [
    PktTab(title: 'Expense', icon: PktIcons.expense),
    PktTab(title: 'Income', icon: PktIcons.income),
  ];

  int selectedIndex = 0;
  int selectedCategoryId = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  void onBack() {
    Navigator.pop(context);
  }

  void onCategorySelected(int id, String name) {
    setState(() {
      selectedCategoryId = id;
      _titleController.text = name;
    });
  }

  void onSave() async {
    try {
      await ref
          .read(transactionRepositoryProvider)
          .create(
            CreateTransactionRequest(
              walletId: 2,
              type: selectedIndex == 0 ? 'expense' : 'income',
              amount: double.parse(_amountController.text),
              categoryId: selectedCategoryId,
              title: _titleController.text,
              note: _noteController.text,
              transactionDate: DateTime.now(),
            ),
          );

      Navigator.pop(context);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    return Container(
      decoration: BoxDecoration(gradient: AppColor.pktGradientBackground),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leadingWidth: 100,
          toolbarHeight: 60,
          leading: Padding(
            padding: EdgeInsets.only(left: 20),
            child: GestureDetector(
              onTap: onBack,
              child: Row(
                spacing: 6,
                children: [
                  PktIcon(
                    icon: PktIcons.arrowLeftRound,
                    size: 16,
                    color: Colors.black,
                  ),
                  Text(
                    'Back',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          title: Text('Add Transaction'),
          titleTextStyle: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.43,
            color: Color(0xFF1F2937),
          ),
          backgroundColor: Colors.transparent,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: 24, right: 24, top: 12),
              child: Column(
                spacing: 12,
                children: [
                  PktTabSwitcher(
                    tabs: tabs,
                    onTab: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    selectedIndex: selectedIndex,
                  ),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF).withValues(alpha: 0.5),
                      border: Border.all(
                        color: Color(0xFFFFFFFF).withValues(alpha: 0.7),
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF8A8A8A).withValues(alpha: 0.08),
                          blurRadius: 32,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 12,
                      children: [
                        Text(
                          'AMOUNT',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            hintText: '0.00',
                            hintStyle: TextStyle(
                              fontSize: 52,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          style: TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Tap tp enter amount',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                  categories.when(
                    data: (data) {
                      // onCategorySelected(data[0].id);
                      return _listCategorySelectedView(
                        data,
                        selectedCategoryId,
                        onCategorySelected,
                        selectedIndex,
                      );
                    },
                    error: (error, stackTrace) => Container(),
                    loading: () => Container(),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF).withValues(alpha: 0.55),
                      border: Border.all(
                        color: Color(0xFFFFFFFF).withValues(alpha: 0.72),
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF000000).withValues(alpha: 0.07),
                          blurRadius: 24,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        //  Padding(
                        //   padding: EdgeInsets.symmetric(
                        //     horizontal: 20,
                        //     vertical: 16,
                        //   ),
                        //   child: Row(
                        //     spacing: 12,
                        //     children: [
                        //       Container(
                        //         width: 36,
                        //         height: 36,
                        //         decoration: BoxDecoration(
                        //           color: Color(
                        //             0xFF000000,
                        //           ).withValues(alpha: 0.1),
                        //           borderRadius: BorderRadius.circular(11),
                        //         ),
                        //         child: PktIcon(
                        //           icon: PktIcons.calendar,
                        //           gradient: AppColor.pktGradient,
                        //           size: 15,
                        //         ),
                        //       ),
                        //       Column(
                        //         crossAxisAlignment: CrossAxisAlignment.start,
                        //         children: [
                        //           Text(
                        //             'DATE',
                        //             style: TextStyle(
                        //               fontSize: 11,
                        //               fontWeight: FontWeight.w600,
                        //               color: Color(0xFF6B7280),
                        //             ),
                        //           ),
                        //           Text(
                        //             'Today, Jan 15, 2025',
                        //             style: TextStyle(
                        //               fontSize: 15,
                        //               fontWeight: FontWeight.w600,
                        //               color: Color(0xFF1F2937),
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // Divider(
                        //   color: Color(0xFF6B7280).withValues(alpha: 0.09),
                        // ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 12,
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: Color(
                                    0xFF000000,
                                  ).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: PktIcon(
                                  icon: PktIcons.edit,
                                  gradient: AppColor.pktGradient,
                                  size: 15,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 6,
                                  children: [
                                    Text(
                                      'TITLE',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                    TextField(
                                      controller: _titleController,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: 'Add note...',
                                        hintStyle: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: Color(
                                            0xFF6B7280,
                                          ).withValues(alpha: 0.5),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: Color(0xFF6B7280).withValues(alpha: 0.09),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 12,
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: Color(
                                    0xFF000000,
                                  ).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: PktIcon(
                                  icon: PktIcons.edit,
                                  gradient: AppColor.pktGradient,
                                  size: 15,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 6,
                                  children: [
                                    Text(
                                      'NOTES',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                    TextField(
                                      controller: _noteController,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: 'Add note...',
                                        hintStyle: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: Color(
                                            0xFF6B7280,
                                          ).withValues(alpha: 0.5),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: GestureDetector(
            onTap: onSave,
            child: Container(
              height: 52,
              width: double.infinity,

              decoration: BoxDecoration(
                gradient: AppColor.pktGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  'Save',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _listCategorySelectedView(
  List<Categories> categories,
  int selectedId,
  Function(int, String) onSelected,
  int selectedType,
) {
  return SizedBox(
    width: double.infinity,
    child: Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CATEGORY',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF6B7280),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categories
              .map(
                (item) => GestureDetector(
                  onTap: () => onSelected(item.id, item.name),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    // width: 60,
                    // height: 60,
                    decoration: BoxDecoration(
                      color: selectedId == item.id ? null : Colors.white,
                      // border: selectedId == item.id
                      //     ? null
                      //     : Border.all(color: Color(0xFFEDE7E7)),
                      gradient: selectedId == item.id
                          ? AppColor.pktGradient
                          : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4,
                      children: [
                        // PktIcon.fromName(
                        //   name: item.name,
                        //   color: selectedId == item.id
                        //       ? Colors.white
                        //       : Color(0xFFA0A0A0),
                        // ),
                        Text(
                          item.name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: selectedId == item.id
                                ? Colors.white
                                : Color(0xFFA0A0A0),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    ),
  );
}
