import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:condexpress/themes/theme_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CodigoEmailPage extends StatefulWidget {
  final String email;
  const CodigoEmailPage({super.key, required this.email});

  @override
  State<CodigoEmailPage> createState() => _CodigoEmailPageState();
}

class _CodigoEmailPageState extends State<CodigoEmailPage> {
  final _codigoController = TextEditingController();
  bool _isLoading = false; // Para mostrar carregamento no botão

  @override
  void dispose() {
    _codigoController.dispose();
    super.dispose();
  }

  // Função separada para organizar a lógica de envio
  Future<void> _verificarCodigo() async {
    final codigo = _codigoController.text;
    final email = widget.email;

    if (codigo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, digite o código.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://seu-servidor.com/verify-code'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'codigo': codigo}),
      );

      if (!mounted) return; // Verifica se o widget ainda existe

      if (response.statusCode == 200) {
        // Código verificado com sucesso
        context.go('/reset-password', extra: {'email': email});
      } else {
        _mostrarErro('Código inválido ou expirado.');
      }
    } catch (error) {
      if (mounted) {
        _mostrarErro('Erro de conexão. Verifique sua internet.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _mostrarErro(String mensagem) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Atenção'),
        content: Text(mensagem),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Acessando o provider
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/trocar_senha');
            }
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.themeMode == ThemeMode.light
                  ? Icons.nightlight_round
                  : Icons.wb_sunny,
            ),
            onPressed: () {
              final newMode = themeProvider.themeMode == ThemeMode.light
                  ? ThemeMode.dark
                  : ThemeMode.light;

              // O listen: false já é padrão no read, mas no of precisa ser explícito se for fora da build,
              // aqui dentro do build está ok usar assim, mas o ideal seria usar themeProvider.setThemeMode direto se ele notificar.
              themeProvider.setThemeMode(newMode);
            },
          ),
        ],
      ),
      body: Center(
        // Center ajuda a centralizar em telas grandes
        child: SingleChildScrollView(
          // Evita erro de pixel overflow se o teclado subir
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            // CORREÇÃO PRINCIPAL: Adicionado Column e TextField
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Verificação de Email",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  "Digite o código enviado para ${widget.email}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 20),

                // Campo de texto que estava faltando
                TextField(
                  controller: _codigoController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Código de Verificação',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),

                const SizedBox(height: 400),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(
                      double.infinity,
                      50,
                    ), // Altura 50 fica melhor para toque
                  ),
                  onPressed: _isLoading ? null : _verificarCodigo,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Verificar Código'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
