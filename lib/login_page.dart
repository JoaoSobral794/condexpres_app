import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:condexpress/themes/theme_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordObscured = true;

  @override
  void initState() {
    super.initState();
    // Adiciona um listener para reconstruir a UI quando o texto da senha mudar.
    _passwordController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    // Estilo de texto para os campos de entrada, adaptável ao tema.
    final hintStyle = TextStyle(
      fontSize: 18,
      color: Theme.of(context).textTheme.bodyLarge?.color?.withAlpha(153),
    );

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Ícone para alternar o tema.
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(
                    themeProvider.themeMode == ThemeMode.light
                        ? Icons.nightlight_round
                        : Icons.wb_sunny,
                  ),
                  onPressed: () {
                    final newMode = themeProvider.themeMode == ThemeMode.light
                        ? ThemeMode.dark
                        : ThemeMode.light;
                    Provider.of<ThemeProvider>(
                      context,
                      listen: false,
                    ).setThemeMode(newMode);
                  },
                ),
              ),

              // Logo do aplicativo.
              Image.asset('assets/images/Icon.png', height: 300),
              const SizedBox(height: 30),

              // Campo de texto para email, CPF ou login.
              TextField(
                decoration: InputDecoration(
                  hintText: "Email, CPF ou Login",
                  hintStyle: hintStyle,
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Campo de texto para a senha com ícone de visibilidade.
              TextField(
                controller: _passwordController,
                obscureText: _isPasswordObscured,
                decoration: InputDecoration(
                  hintText: "Senha",
                  hintStyle: hintStyle,
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: _passwordController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            _isPasswordObscured
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordObscured = !_isPasswordObscured;
                            });
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 10),

              // Link para recuperação de senha.
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.go('/trocar_senha'),
                  child: Text(
                    "Esqueceu a senha?",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(fontSize: 18.0),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Botão de Login.
              ElevatedButton(
                onPressed: () {}, // Ação de login a ser implementada.
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  padding: const EdgeInsets.all(18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  'Login',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Theme.of(context).textTheme.labelLarge?.color,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Botão para criar uma nova conta.
              ElevatedButton(
                onPressed: () => context.go('/cadastro'),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  padding: const EdgeInsets.all(18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  'Criar Conta',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Theme.of(context).textTheme.labelLarge?.color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
