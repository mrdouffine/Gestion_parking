import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'data/services/user_service.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/pages/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserService().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = UserService().isLoggedIn;
    return MaterialApp(
      title: 'ParkManager Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: isLoggedIn ? const HomePage() : const LoginPage(),
    );
  }
}
