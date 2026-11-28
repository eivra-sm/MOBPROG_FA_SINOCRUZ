import 'package:fa6_sinocruz/login.dart';
import 'package:fa6_sinocruz/registration.dart';
import 'package:fa6_sinocruz/home_screen.dart';
import 'package:fa6_sinocruz/item_list.dart';
import 'package:flutter/material.dart';

Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.delayed(const Duration(milliseconds: 500));
}

void main() async {
  await initializeApp();
  runApp(const FA6App());
}

class MockAuthService {
  static final Map<String, String> _users = {
    'student@example.com': 'password123',
  };
  static String? currentUser;

  static bool register(String email, String password) {
    if (_users.containsKey(email)) return false;
    _users[email] = password;
    currentUser = email;
    return true;
  }

  static bool login(String email, String password) {
    if (_users[email] == password) {
      currentUser = email;
      return true;
    }
    return false;
  }

  static void logout() {
    currentUser = null;
  }
}

class FA6App extends StatelessWidget {
  const FA6App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Box Offices Hits',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegistrationPage(),
        '/welcome': (context) => const WelcomePage(),
        '/listview': (context) => const ItemList(),
      },
    );
  }
}
