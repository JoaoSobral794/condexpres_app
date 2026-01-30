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

    // Estilo de texto para os campos de entrada.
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

              // Campo de texto para email.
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
              const SizedBox(height: 10),

              // Campo de texto para a senha.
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
              const SizedBox(height: 10),

              // Botão de Login.
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.blue[400]
                      : Colors.grey.shade800,

                  foregroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.black
                      : Colors.white,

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

                    color: themeProvider.themeMode == ThemeMode.light
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Botão Criar Conta.
              ElevatedButton(
                onPressed: () => context.go('/cadastro'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.blue[400]
                      : Colors.grey.shade800,

                  foregroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.black
                      : Colors.white,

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

                    color: themeProvider.themeMode == ThemeMode.light
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10), // Espaçamento para o novo botão
              // --- NOVO BOTÃO: ENTRAR COM GOOGLE ---
              ElevatedButton.icon(
                onPressed: () {},
                icon: Image.asset(
                  'assets/images/google.png', // Certifique-se de ter este ícone
                  height: 24,
                ),

                label: const Text(
                  'Entrar com Google',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),

                style: ElevatedButton.styleFrom(
                  // Cor de fundo branca no tema claro, cinza no escuro (estilo Google)
                  backgroundColor: themeProvider.themeMode == ThemeMode.light
                      ? const Color.fromARGB(255, 230, 230, 230)
                      : Colors.grey.shade800,
                  // Cor do texto oposta ao fundo
                  foregroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.black
                      : Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.all(18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    // Borda sutil no modo claro para destacar do fundo branco
                    side: themeProvider.themeMode == ThemeMode.light
                        ? BorderSide(color: Colors.grey.shade300)
                        : BorderSide.none,
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),

              const SizedBox(height: 10), // Espaçamento para o novo botão

              ElevatedButton.icon(
                onPressed: () {
                  debugPrint('Login com a Microsoft iniciado');
                },
                icon: Image.asset(
                  'assets/images/microsoft.png', // Certifique-se de ter este ícone
                  height: 30,
                ),

                label: const Text(
                  'Entrar com Microsoft',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),

                style: ElevatedButton.styleFrom(
                  // Cor de fundo branca no tema claro, cinza no escuro (estilo Google)
                  backgroundColor: themeProvider.themeMode == ThemeMode.light
                      ? const Color.fromARGB(255, 230, 230, 230)
                      : Colors.grey.shade800,
                  // Cor do texto oposta ao fundo
                  foregroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.black
                      : Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.all(18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    // Borda sutil no modo claro para destacar do fundo branco
                    side: themeProvider.themeMode == ThemeMode.light
                        ? BorderSide(color: Colors.grey.shade300)
                        : BorderSide.none,
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
