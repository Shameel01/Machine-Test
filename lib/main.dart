import 'package:flutter/material.dart';
import 'package:machine_test/ui/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:machine_test/providers/auth_provider.dart';
import 'package:machine_test/providers/item_provider.dart';
import 'package:machine_test/ui/screens/login_screen.dart';
import 'package:machine_test/ui/theme/app_theme.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ItemProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Machine Test',
        theme: AppTheme.light(),
        home: const SplashScreen(),
      ),
    );
  }
}
