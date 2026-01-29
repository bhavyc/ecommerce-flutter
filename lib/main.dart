import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/network/api_client.dart';
import 'features/auth/state/auth_provider.dart';

import 'features/auth/ui/login_page.dart';
import 'features/auth/ui/register_page.dart';
import 'features/home/ui/home_page.dart';

void main() {
  runApp(const Root());
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    final api = ApiClient();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(api)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "BharatMart",
        theme: AppTheme.light(),
        initialRoute: "/login",
        routes: {
          "/login": (_) => const LoginPage(),
          "/register": (_) => const RegisterPage(), // ✅ IMPORTANT
          "/home": (_) => const HomePage(),
        },
      ),
    );
  }
}
