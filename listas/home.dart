import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Define que é uma Lista que contém apenas Mapas, onde as chaves são Strings e os valores podem ser dinâmicos.
  final List<Map<String, dynamic>> _itens = [];

  @override
  void initState() {
    super.initState();
    _carregarItens();
  } // Fecha o initState

  void _carregarItens() {
    _itens.clear();

    for (int i = 0; i <= 10; i++) {
      final Map<String, dynamic> item = {
        "titulo": "Título $i Lorem ipsum dolor sit amet.",
        "descricao": "Descrição $i ipsum dolor sit amet.",
      };

      _itens.add(item);
    } // Fecha o for
  } // Fecha o _carregarItens

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista")),

      body: Container(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
          itemCount: _itens.length,
          itemBuilder: (context, indice) {
            final String titulo = _itens[indice]["titulo"] as String;
            final String descricao = _itens[indice]["descricao"] as String;

            return ListTile(title: Text(titulo), subtitle: Text(descricao));
          },
        ),
      ),
    );
  }
}
