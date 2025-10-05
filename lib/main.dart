import 'package:expense_tracker_provider_new/screens/add_edit_screen.dart';
import 'package:expense_tracker_provider_new/screens/transaction_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/transaction_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TransactionProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      initialRoute: '/', // ✅ หน้าแรก
      routes: {
        '/': (context) => const TransactionListScreen(),
        AddEditScreen.routeName: (context) => const AddEditScreen(),
      },
    );
  }
}
