import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../pages/detalhes_page.dart';

class ProdutoCard extends StatefulWidget {
  final Produto produto;
  const ProdutoCard({super.key, required this.produto});

  @override
  State<ProdutoCard> createState() => _ProdutoCardState();
}

class _ProdutoCardState extends State<ProdutoCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => _expanded = !_expanded);
        Future.delayed(const Duration(milliseconds: 200), () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalhesPage(produto: widget.produto),
            ),
          );
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        width: _expanded ? 200 : 160,
        height: _expanded ? 200 : 160,
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(_expanded ? 20 : 40),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
        ),
        child: Hero(
          tag: widget.produto.id,
          child: Image.network(widget.produto.imagem, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
