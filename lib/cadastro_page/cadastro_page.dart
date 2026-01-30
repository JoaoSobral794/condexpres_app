// Importa o pacote principal do Flutter para a construção de widgets da UI.
import 'package:flutter/material.dart';
// Importa o pacote go_router para gerenciar a navegação entre as telas.
import 'package:go_router/go_router.dart';
// Importa o pacote provider para o gerenciamento de estado.
import 'package:provider/provider.dart';
// Importa o ThemeProvider para permitir a troca de temas (claro/escuro).
import 'package:condexpress/themes/theme_provider.dart';

// Define a classe CadastroPage, que é um StatefulWidget, pois seu estado pode mudar.
class CadastroPage extends StatefulWidget {
  // Construtor constante para a classe CadastroPage.
  const CadastroPage({super.key});

  // Cria e retorna o estado associado a este widget.
  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

// Define a classe de estado _CadastroPageState para o widget CadastroPage.
class _CadastroPageState extends State<CadastroPage> {
  // Variável booleana para controlar a visibilidade do campo de senha.
  bool _isPasswordObscured = true;
  // Variável booleana para controlar a visibilidade do campo de confirmação de senha.
  bool _isConfirmPasswordObscured = true;

  // O método build constrói a interface gráfica do widget.
  @override
  Widget build(BuildContext context) {
    // Obtém o tamanho da tela do dispositivo (largura e altura).
    final Size size = MediaQuery.of(context).size;
    // Obtém a instância do ThemeProvider para acessar e modificar o tema.
    final themeProvider = Provider.of<ThemeProvider>(context);
    // Define um estilo de texto padrão para as dicas (hints) dos campos de entrada.
    final hintStyle = TextStyle(fontSize: 18);

    // Retorna um widget Scaffold, que fornece a estrutura básica da tela (app bar, body, etc.).
    return Scaffold(
      // Define a barra de aplicativos no topo da tela.
      appBar: AppBar(
        // Define o fundo da AppBar como transparente.
        backgroundColor: Colors.transparent,
        // Remove a sombra (elevação) da AppBar.
        elevation: 0,
        // Adiciona um widget no início da AppBar.
        leading: IconButton(
          // Define o ícone de seta para voltar.
          icon: Icon(Icons.arrow_back),
          // --- CORREÇÃO AQUI ---
          // Verifica se pode voltar. Se sim, volta. Se não, vai para o login.
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/login'); // Redireciona para a tela de login
            }
          },
        ),
        // Adiciona uma lista de widgets no final da AppBar.
        actions: [
          // Adiciona um botão de ícone para alternar o tema.
          IconButton(
            // Define o ícone com base no tema atual (lua para claro, sol para escuro).
            icon: Icon(
              themeProvider.themeMode == ThemeMode.light
                  ? Icons.nightlight_round
                  : Icons.wb_sunny,
            ),
            // Define a ação a ser executada ao pressionar o ícone.
            onPressed: () {
              // Determina o novo modo de tema (inverte o atual).
              final newMode = themeProvider.themeMode == ThemeMode.light
                  ? ThemeMode.dark
                  : ThemeMode.light;
              // Solicita ao ThemeProvider que altere o tema, sem ouvir por mudanças aqui.
              Provider.of<ThemeProvider>(
                context,
                listen: false,
              ).setThemeMode(newMode);
            },
          ),
        ],
      ),
      // Define o corpo principal da tela, envolto em um SingleChildScrollView para permitir rolagem.
      body: SingleChildScrollView(
        // Adiciona um container como filho.
        child: Container(
          // Define o preenchimento horizontal para o conteúdo.
          padding: const EdgeInsets.symmetric(horizontal: 20),
          // Organiza os widgets filhos em uma coluna vertical.
          child: Column(
            // Alinha os filhos à esquerda no eixo transversal (horizontal).
            crossAxisAlignment: CrossAxisAlignment.start,
            // Lista de widgets filhos da coluna.
            children: [
              // Adiciona um espaço vertical de 20 pixels.
              SizedBox(height: 20),
              // Adiciona o texto do título da página.
              Text(
                'Criar Conta',
                // Define o estilo do texto do título.
                style: TextStyle(
                  // Define o tamanho da fonte de forma responsiva com base na largura da tela.
                  fontSize: size.width * 0.08,
                  // Define o peso da fonte como negrito.
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Adiciona um espaço vertical de 10 pixels.
              SizedBox(height: 10),
              // Adiciona o texto do subtítulo da página.
              Text(
                'Preencha os campos para continuar',
                // Define o estilo do texto do subtítulo.
                style: TextStyle(
                  // Define o tamanho da fonte de forma responsiva.
                  fontSize: size.width * 0.04,
                  // Define a cor do texto com base no tema atual.
                  color: themeProvider.themeMode == ThemeMode.light
                      ? Colors.black87
                      : Colors.grey,
                ),
              ),

              // Adiciona um espaço vertical de 40 pixels.
              SizedBox(height: 40),
              // Adiciona um campo de texto para o nome completo.
              TextField(
                // Define a decoração do campo de texto.
                decoration: InputDecoration(
                  // Define o texto de dica que aparece quando o campo está vazio.
                  hintText: "Nome Completo",
                  // Aplica o estilo de dica definido anteriormente.
                  hintStyle: hintStyle,
                  // Define a borda do campo de texto.
                  border: OutlineInputBorder(
                    // Define o raio das bordas para torná-las arredondadas.
                    borderRadius: BorderRadius.circular(20),
                    // Remove a linha da borda.
                    borderSide: BorderSide.none,
                  ),
                  // Indica que o campo deve ser preenchido com uma cor.
                  filled: true,
                  // Define a cor de preenchimento com base na cor do card do tema atual.
                  fillColor: Theme.of(context).cardColor,
                  // Define o preenchimento interno do conteúdo do campo.
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                ),
              ),
              // Adiciona um espaço vertical de 15 pixels.
              SizedBox(height: 15),

              // Adiciona um campo de texto para o e-mail.
              TextField(
                // Define a decoração do campo de texto.
                decoration: InputDecoration(
                  // Define o texto de dica.
                  hintText: "E-mail",
                  // Aplica o estilo de dica.
                  hintStyle: hintStyle,
                  // Define a borda do campo.
                  border: OutlineInputBorder(
                    // Arredonda as bordas.
                    borderRadius: BorderRadius.circular(20),
                    // Remove a linha da borda.
                    borderSide: BorderSide.none,
                  ),
                  // Habilita o preenchimento de cor.
                  filled: true,
                  // Define a cor de preenchimento.
                  fillColor: Theme.of(context).cardColor,
                  // Define o preenchimento interno.
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                ),
              ),
              // Adiciona um espaço vertical de 15 pixels.
              SizedBox(height: 15),
              // Adiciona um campo de texto para a senha.
              TextField(
                // Oculta o texto digitado (para senhas).
                obscureText: _isPasswordObscured,
                // Define a decoração do campo.
                decoration: InputDecoration(
                  // Define o texto de dica.
                  hintText: "Senha",
                  // Aplica o estilo de dica.
                  hintStyle: hintStyle,
                  // Define a borda.
                  border: OutlineInputBorder(
                    // Arredonda as bordas.
                    borderRadius: BorderRadius.circular(20),
                    // Remove a linha da borda.
                    borderSide: BorderSide.none,
                  ),
                  // Habilita o preenchimento.
                  filled: true,
                  // Define a cor de preenchimento.
                  fillColor: Theme.of(context).cardColor,
                  // Define o preenchimento interno.
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  // Adiciona um ícone no final do campo de texto.
                  suffixIcon: IconButton(
                    // Define o ícone com base na visibilidade da senha.
                    icon: Icon(
                      _isPasswordObscured
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    // Define a ação ao pressionar o ícone.
                    onPressed: () {
                      // Atualiza o estado do widget para reconstruir a UI.
                      setState(() {
                        // Inverte o valor da variável de visibilidade da senha.
                        _isPasswordObscured = !_isPasswordObscured;
                      });
                    },
                  ),
                ),
              ),
              // Adiciona um espaço vertical de 15 pixels.
              SizedBox(height: 15),
              // Adiciona um campo de texto para confirmar a senha.
              TextField(
                // Oculta o texto digitado.
                obscureText: _isConfirmPasswordObscured,
                // Define a decoração do campo.
                decoration: InputDecoration(
                  // Define o texto de dica.
                  hintText: "Confirmar Senha",
                  // Aplica o estilo de dica.
                  hintStyle: hintStyle,
                  // Define a borda.
                  border: OutlineInputBorder(
                    // Arredonda as bordas.
                    borderRadius: BorderRadius.circular(20),
                    // Remove a linha da borda.
                    borderSide: BorderSide.none,
                  ),
                  // Habilita o preenchimento.
                  filled: true,
                  // Define a cor de preenchimento.
                  fillColor: Theme.of(context).cardColor,
                  // Define o preenchimento interno.
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  // Adiciona um ícone no final do campo.
                  suffixIcon: IconButton(
                    // Define o ícone com base na visibilidade da confirmação de senha.
                    icon: Icon(
                      _isConfirmPasswordObscured
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    // Define a ação ao pressionar o ícone.
                    onPressed: () {
                      // Atualiza o estado do widget.
                      setState(() {
                        // Inverte o valor da variável de visibilidade.
                        _isConfirmPasswordObscured =
                            !_isConfirmPasswordObscured;
                      });
                    },
                  ),
                ),
              ),
              // Adiciona um espaço vertical de 40 pixels.
              SizedBox(height: 40),
              // Adiciona um botão elevado para o cadastro.
              ElevatedButton(
                // Define a ação a ser executada ao pressionar o botão (atualmente vazia).
                onPressed: () {},
                // Define o estilo do botão.
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.blue[400]
                      : Colors.grey.shade800,

                  foregroundColor: themeProvider.themeMode == ThemeMode.light
                      ? Colors.black
                      : Colors.white,
                  // Remove a sombra do botão.
                  elevation: 0,
                  // Define o preenchimento interno do botão.
                  padding: EdgeInsets.all(20),
                  // Define a forma do botão com bordas arredondadas.
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  // Define o tamanho mínimo do botão para ocupar toda a largura disponível.
                  minimumSize: Size(double.infinity, 50),
                ),
                // Define o widget filho do botão (o texto).
                child: Text(
                  'Cadastrar',
                  // Define o estilo do texto do botão.
                  style: TextStyle(
                    // Define o peso da fonte como negrito.
                    fontWeight: FontWeight.bold,
                    // Define o tamanho da fonte.
                    fontSize: 18,
                    // Define a cor do texto com base no tema.
                    color: themeProvider.themeMode == ThemeMode.light
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
              ),
              // Adiciona um espaço vertical de 20 pixels.
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
