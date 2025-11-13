import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'cadastro_page.dart';
import 'home.dart';
import 'login_page.dart';
import 'recuperar_senha.dart';
import 'splash_screen.dart';
import 'themes/app_theme.dart';
import 'themes/theme_provider.dart';
import 'alteracao_senha/trocar_senha.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'CondExpress',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.themeMode,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            routerConfig: GoRouter(
              initialLocation: '/splash',
              routes: [
                GoRoute(
                  path: '/splash',
                  builder: (context, state) => const SplashScreen(),
                ),
                GoRoute(
                  path: '/login',
                  builder: (context, state) => const LoginPage(),
                ),
                GoRoute(
                  path: '/home',
                  builder: (context, state) => const HomePage(),
                ),
                GoRoute(
                  path: '/cadastro',
                  builder: (context, state) => const CadastroPage(),
                ),
                GoRoute(
                  path: '/recuperar_senha',
                  builder: (context, state) => const RecuperarSenha(),
                ),
                GoRoute(
                  path: '/trocar_senha',
                  builder: (context, state) => const TrocaSenhaPage(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
