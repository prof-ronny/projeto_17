import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../animation/pulsating_button.dart';
import 'carrinho_page.dart';

class DetalhesPage extends StatelessWidget {
  final Produto produto;
  const DetalhesPage({super.key, required this.produto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produto.nome)),
      body: Column(
        children: [
          Hero(
            tag: produto.id,
            child: Image.network(produto.imagem, height: 300),
          ),
          const SizedBox(height: 20),
          PulsatingButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CarrinhoPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
