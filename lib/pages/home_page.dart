import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../widgets/produto_card.dart';

class HomePage extends StatelessWidget {
  final List<Produto> produtos = [
    Produto(
      id: '1',
      nome: 'Produto 1',
      imagem: 'https://picsum.photos/200/300',
    ),
    Produto(
      id: '2',
      nome: 'Produto 2',
      imagem: 'https://picsum.photos/200/300',
    ),
    // Adicione mais produtos conforme necessário
  ];

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loja de Produtos')),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          return ProdutoCard(produto: produtos[index]);
        },
      ),
    );
  }
}
