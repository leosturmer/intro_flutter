import 'dart:math';

import 'package:dados_entre_telas/minha_versao/_main.dart';
import 'package:flutter/material.dart';

class TelaSecundaria extends StatelessWidget {
  final String valor;

  const TelaSecundaria({super.key, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tela Secundária"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: <Widget>[
            Text(
              "Segunda tela!",
              style: const TextStyle(fontSize: 18),
            ),
            Image.asset(valor),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.all(15),

              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>
                  const TelaPrincipal(),
                  ),
                );
              },
              child: Image.asset("assets/images/botao_voltar.png"),
            ),
          ],
        ),
      ),
    );
  }
}
