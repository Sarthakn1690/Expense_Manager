import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as rp;
import 'providers/expense_provider.dart';
import 'providers/state_examples.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    // Wrapping with Provider for main state
    ChangeNotifierProvider(
      create: (context) => ExpenseProvider(),
      // Wrapping with Riverpod ProviderScope for Riverpod example
      child: const rp.ProviderScope(
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Wrapping with InheritedWidget example
    return ThemeInheritedWidget(
      data: AppThemeData(primaryColor: Colors.indigo),
      child: MaterialApp(
        title: 'Smart Expense Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
