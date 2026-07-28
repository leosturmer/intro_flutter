import 'package:flutter/material.dart';
import 'dart:math';
import 'resultado.dart';

class Jogar extends StatelessWidget {
  const Jogar({super.key});

  // Função privada que contém a lógica do jogo e navegação
  void _exibirResultado(BuildContext context) {
    var itens = ['cara', 'coroa'];

    var numero = Random().nextInt(itens.length);
    var resultado = itens[numero];

    // Empilhamento
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Resultado(valor: resultado)),
    );
  } // void

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff61bd86),
      body: Container(
        padding: const EdgeInsets.all(32),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: <Widget>[
            Image.asset('assets/images/logo.png'),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: () => _exibirResultado(context),
              child: Image.asset('assets/images/botao_jogar.png'),
            ),
          ],
        ),
      ),
    );
  }
}
