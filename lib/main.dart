import 'package:flutter/material.dart';
import 'second_screen.dart'; // Importa a tela separada 'SecondScreen'
import 'terceira_screen.dart'; // Importa a tela separada 'TerceiraScreen'

void main() {
  runApp(const MyApp()); // Ponto de entrada do aplicativo Flutter
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo', // Define o título do aplicativo
      theme: ThemeData(
        primarySwatch: Colors.blue, // Define a cor principal do tema como azul
      ),
      home: const HomeScreen(), // Define a tela inicial do aplicativo como 'HomeScreen'
    );
  }
}

// Transforma HomeScreen em um StatefulWidget para permitir mudanças de estado
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showWelcomeText = false; // Variável de estado para controlar a exibição do texto

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela Inicial'), // Define o título da AppBar
      ),
      drawer: Drawer( // Adiciona um menu lateral (drawer) ao Scaffold
        child: ListView(
          padding: EdgeInsets.zero, // Remove o padding padrão da ListView
          children: <Widget>[
            const DrawerHeader( // Cabeçalho do menu lateral
              decoration: BoxDecoration(
                color: Colors.blue, // Fundo azul para o cabeçalho
              ),
              child: Text(
                'Menu', // Texto do cabeçalho
                style: TextStyle(
                  color: Colors.white, // Cor do texto do cabeçalho
                  fontSize: 24, // Tamanho da fonte do texto
                ),
              ),
            ),
            ListTile( // Item do menu lateral
              leading: const Icon(Icons.home), // Ícone do item
              title: const Text('Página Inicial'), // Texto do item
              onTap: () {
                setState(() {
                  _showWelcomeText = true; // Atualiza o estado para mostrar o texto de boas-vindas
                });
                Navigator.pop(context); // Fecha o menu lateral ao clicar
              },
            ),
            ListTile( // Outro item do menu lateral
              leading: const Icon(Icons.arrow_forward), // Ícone de seta
              title: const Text('Segunda Tela'), // Texto do item
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondScreen()),
                ); // Navega para a segunda tela
              },
            ),
            ListTile( // Outro item do menu lateral
              leading: const Icon(Icons.arrow_forward), // Ícone de seta
              title: const Text('Terceira Tela'), // Texto do item
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TerceiraScreen()),
                ); // Navega para a terceira tela
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centraliza o conteúdo verticalmente
          children: <Widget>[
            if (_showWelcomeText) // Condicional para mostrar o texto de boas-vindas
              const Text(
                'Bem-vindo à Tela Inicial!', // Texto de boas-vindas
                style: TextStyle(fontSize: 24),
              ),
            ElevatedButton( // Botão elevado no centro da tela
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondScreen()),
                ); // Navega para a segunda tela ao clicar no botão
              },
              child: const Text('Ir para a Segunda Tela'), // Texto do botão
            ),
          ],
        ),
      ),
    );
  }
}