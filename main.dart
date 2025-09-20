import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:budget_subscription_template/screens/home_screen.dart';
import 'package:budget_subscription_template/services/storage_service.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  await storage.init();
  runApp(MyApp(storage: storage));
}

class MyApp extends StatelessWidget {
  final StorageService storage;
  const MyApp({required this.storage, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BudgetProvider(storage)),
      ],
      child: MaterialApp(
        title: 'Budget & Subs Template',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.teal,
        ),
        home: HomeScreen(),
      ),
    );
  }
}
