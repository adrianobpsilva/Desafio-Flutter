import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

@override
Widget build(BuildContext context) {
  // Lista de caminhos das imagens locais
  final List<String> images = [
  'assets/aladim.jpg',
  'assets/ari.jpg',
  'assets/belafera.jpg',
  'assets/enrolados.jpg',
  'assets/merida.jpg',
  'assets/moana.jpg',
  ];
  return Scaffold(
    appBar: AppBar(
      title: const Text('Segunda Tela'), // Título da AppBar
    ),
    body: GridView.builder(
      padding: const EdgeInsets.all(10.0), // Espaçamento ao redor do grid
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Número de colunas na grade
        crossAxisSpacing: 10.0, // Espaçamento entre as colunas
        mainAxisSpacing: 10.0, // Espaçamento entre as linhas
      ),
      itemCount: images.length, // Número de imagens na lista
      itemBuilder: (context, index) {
        return Image.asset( // Exibe a imagem local
          images[index],
          fit: BoxFit.cover, // Define o ajuste da imagem para cobrir a área
        );
      },
    ),
  );
}
}
