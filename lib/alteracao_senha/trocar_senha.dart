import 'package:flutter/material.dart';
// Importa o Provider para gerenciamento de estado, como o tema.
import 'package:provider/provider.dart';
// Importa o provedor de tema para alternar entre os modos claro e escuro.
import 'package:condexpress/themes/theme_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// ignore_for_file: avoid_print
// REMOVIDA: A importação 'enviar_token.dart' não é necessária, pois a função está aqui.

// SenhaPage é um StatefulWidget, pois seu conteúdo pode mudar.
class TrocaSenhaPage extends StatefulWidget {
  // Construtor constante para o widget.
  const TrocaSenhaPage({super.key});

  // Cria o estado mutável para este widget.
  @override
  State<TrocaSenhaPage> createState() => _TrocaSenhaPageState();
}

// A classe de estado para SenhaPage.
class _TrocaSenhaPageState extends State<TrocaSenhaPage> {
  // 1. DECLARE O CONTROLLER
  final _emailController = TextEditingController();

  // 2. FAÇA O 'DISPOSE' PARA LIMPAR A MEMÓRIA QUANDO A TELA FOR FECHADA
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // O método build é responsável por construir a árvore de widgets.
  @override
  Widget build(BuildContext context) {
    // Obtém o tamanho da tela do dispositivo para ajudar no layout responsivo.
    final Size size = MediaQuery.of(context).size;
    // Obtém a instância do ThemeProvider para acessar o estado do tema atual.
    final themeProvider = Provider.of<ThemeProvider>(context);

    // Define um estilo de texto padrão para as dicas (hints) dos campos de texto.
    final hintStyle = TextStyle(fontSize: 18);

    // Scaffold é o layout visual básico para aplicativos Material Design.
    return Scaffold(
      // Barra de aplicativos no topo da tela.
      appBar: AppBar(
        // Define o fundo da AppBar como transparente.
        backgroundColor: Colors.transparent,
        // Remove a sombra da AppBar.
        elevation: 0,
        // Widget que aparece no início da AppBar (botão de voltar).
        leading: IconButton(
          // Ícone de seta para voltar.
          icon: Icon(Icons.arrow_back),
          // Ação ao pressionar o botão: volta para a tela anterior.
          onPressed: () => context.pop(),
        ),
        // Lista de widgets que aparecem no final da AppBar.
        actions: [
          IconButton(
            // O ícone muda dependendo do tema atual.
            icon: Icon(
              themeProvider.themeMode == ThemeMode.light
                  ? Icons
                        .nightlight_round // Ícone de lua para tema claro.
                  : Icons.wb_sunny, // Ícone de sol para tema escuro.
            ),
            // Ação ao pressionar o botão: alterna o tema do aplicativo.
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
        ],
      ),
      // Corpo principal do Scaffold.
      body: SingleChildScrollView(
        // Garante que a área de conteúdo seja rolável.
        child: ConstrainedBox(
          // Define restrições de altura mínima para o conteúdo.
          constraints: BoxConstraints(
            minHeight:
                size.height -
                kToolbarHeight -
                MediaQuery.of(context).padding.top,
          ),
          // Faz com que os filhos tentem ter a mesma altura.
          child: IntrinsicHeight(
            // Container principal que ocupa toda a largura.
            child: Container(
              width: size.width,
              // Define o preenchimento interno do container.
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: 80, // Preenchimento inferior maior para dar espaço.
              ),
              // Organiza os widgets filhos em uma coluna vertical.
              child: Column(
                // Alinha os filhos à esquerda no eixo horizontal.
                crossAxisAlignment: CrossAxisAlignment.start,
                // Distribui o espaço verticalmente entre os filhos.
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Agrupa os widgets da parte superior da tela.
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Centraliza a imagem do ícone.
                      Center(
                        child: Image.asset(
                          'assets/images/Icon.png',
                          // Define a altura da imagem.
                          height: size.height * 0.2,
                        ),
                      ),
                      SizedBox(height: 20), // Espaçamento vertical.
                      // Texto do título "Esqueceu a Senha?".
                      Text(
                        'Esqueceu a Senha ?',
                        style: TextStyle(
                          fontStyle:
                              FontStyle.italic, // Estilo da fonte em itálico.
                          fontSize:
                              size.width * 0.08, // Tamanho da fonte responsivo.
                          fontWeight: FontWeight.bold, // Fonte em negrito.
                        ),
                      ),
                      SizedBox(height: 10), // Espaçamento vertical.
                      // Texto de instrução para o usuário.
                      Text(
                        'Insira seu e-mail para redefinir sua senha ',
                        style: TextStyle(
                          fontStyle:
                              FontStyle.italic, // Estilo da fonte em itálico.
                          fontSize:
                              size.width * 0.04, // Tamanho da fonte responsivo.
                          fontWeight:
                              FontWeight.normal, // Fonte com peso normal.
                        ),
                      ),
                    ],
                  ),
                  // Agrupa os widgets da parte inferior da tela (campo de e-mail e botão).
                  Column(
                    children: [
                      // Container para o campo de texto do e-mail.
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          // Usa a cor do card do tema atual como cor de fundo.
                          color: Theme.of(context).cardColor,
                          // Bordas arredondadas para o container.
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        // Campo de texto para o e-mail.
                        child: TextField(
                          // 3. CONECTE O CONTROLLER AO TEXTFIELD
                          controller: _emailController,
                          // Define o teclado para o tipo e-mail
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            border: InputBorder
                                .none, // Remove a linha de borda padrão do TextField.
                            hintText: "E-mail", // Texto de dica.
                            hintStyle: hintStyle, // Estilo do texto de dica.
                          ),
                        ),
                      ),
                      SizedBox(height: 260), // Espaçamento vertical.
                      // Botão elevado para enviar o e-mail.
                      ElevatedButton(
                        // 4. USE O VALOR DO CONTROLLER NO ONPRESSED
                        onPressed: () {
                          // Aqui você "copia" o texto!
                          // final String emailDigitado = _emailController.text; // Esta linha não é necessária

                          // Chama a função que agora está dentro da classe
                          _enviarTokenPeloPython(_emailController.text);
                        },
                        style: ElevatedButton.styleFrom(
                          elevation: 0, // Sem sombra.
                          padding: EdgeInsets.all(
                            20,
                          ), // Preenchimento interno do botão.
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              20,
                            ), // Bordas arredondadas.
                          ),
                          minimumSize: Size(
                            double.infinity,
                            50,
                          ), // Ocupa toda a largura disponível.
                        ),
                        child: Text(
                          'Enviar',
                          style: TextStyle(
                            fontWeight: FontWeight.bold, // Texto em negrito.
                            fontSize: 18, // Tamanho da fonte.
                            // A cor do texto muda com base no tema.
                            color: themeProvider.themeMode == ThemeMode.light
                                ? Colors.black
                                : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _enviarTokenPeloPython(String email) async {
    // 1. Encontre o IP da sua máquina
    // (Execute 'ipconfig' no CMD do Windows ou 'ifconfig' no Linux/Mac)
    // O IP local geralmente parece com: 192.168.1.10 ou 10.0.2.2 (especial para emulador)

    // !! IMPORTANTE !!
    // Se estiver usando um EMULADOR ANDROID, o IP '10.0.2.2' é um
    // apelido especial que aponta do emulador para o 'localhost' (seu PC).
    // Se estiver em um CELULAR FÍSICO, você DEVE usar o IP da sua rede (ex: 192.168.1.10)

    final String url = 'http://10.0.2.2:5000/enviar-token';

    print('Iniciando envio de e-mail para $email...');
    // (Aqui você pode mostrar um CircularProgressIndicator)

    try {
      // 2. Envia a requisição POST com o e-mail no corpo
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          // Codifica o e-mail em JSON
          'email': email,
        }),
      );

      // 3. Verifica a resposta da API
      if (response.statusCode == 200) {
        // Deu certo!
        final responseBody = jsonDecode(response.body);
        print('Sucesso! Resposta da API: ${responseBody['mensagem']}');
        // (Aqui você mostraria um SnackBar de sucesso)
      } else {
        // Deu erro!
        final responseBody = jsonDecode(response.body);
        print('Erro! Resposta da API: ${responseBody['mensagem']}');
        // (Aqui você mostraria um SnackBar de erro)
      }
    } catch (e) {
      print('Uma exceção do Dart ocorreu: $e');
      // (Isso geralmente acontece se o Flutter não consegue se conectar à API)
    }
  }
}
