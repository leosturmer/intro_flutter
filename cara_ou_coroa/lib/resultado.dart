import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final String valor;

  const Resultado({super.key, required this.valor});

  @override
  Widget build(BuildContext context) {
    String caminhoImagem;

    if (valor == "cara") {
      caminhoImagem = "assets/images/moeda_cara.png";
    } else {
      caminhoImagem = "assets/images/moeda_coroa.png";
    }
    return Scaffold(
      backgroundColor: const Color(0xff61bd86),
      body: Container(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: <Widget>[
            Image.asset(caminhoImagem),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset('assets/images/botao_voltar.png'),
            ),
          ],
        ),
      ),
    );
  }
}
