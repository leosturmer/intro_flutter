import 'dart:math';

import 'package:flutter/material.dart';
import '_tela_secundaria.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatelessWidget{
  const TelaPrincipal({super.key});

  String _sortearImagem (){
    var _caminhoImagem = "assets/images/";

    final List<String> opcoes = ["cara", "coroa"];
    final int numero = Random().nextInt(opcoes.length);

    switch (numero) {
      case 0:
        _caminhoImagem = _caminhoImagem + "moeda_cara.png";

      case 1:
        _caminhoImagem = _caminhoImagem + "moeda_coroa.png";
    }
    return _caminhoImagem;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tela Principal"),
        backgroundColor: Colors.orangeAccent,
      ),

      body: Container(
        child: Column(
          children: <Widget>[
            Padding(padding: EdgeInsetsGeometry.all(16)),
            const Text("Clique na imagem para sortear Cara ou Coroa"),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.all(15),
              ),
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TelaSecundaria(valor: _sortearImagem())),
                ); // Navigator
              },
              child: Image.asset("assets/images/logo.png",

              ),
            ),
          ],
        ),
      ),
    );
  }
}

