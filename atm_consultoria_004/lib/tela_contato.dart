import 'package:flutter/material.dart';

class TelaContato extends StatelessWidget {
  const TelaContato({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Contato"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Image.asset("assets/images/detalhe_contato.png"),
                  const Padding(
                    padding: EdgeInsetsGeometry.only(left: 10),
                    child: Text
                      ("Contato",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              // --------- Início das informações de contato
              const Padding(
                padding: EdgeInsetsGeometry.only(top: 24),
                child: const Text(
                  "atendimento@atmconsultoria.comb.br",
                  style: TextStyle(fontSize: 16)
                ),
              ),

              const Padding(
                padding: EdgeInsetsGeometry.only(top: 16),
                child: const Text(
                    "Telefone: (51) 3625-8596",
                    style: TextStyle(fontSize: 16)
                ),
              ),
              const Padding(
                padding: EdgeInsetsGeometry.only(top: 16),
                child: const Text(
                    "WhatsApp: (51) 99586-5236",
                    style: TextStyle(fontSize: 16)
                ),
              ),
            ],
          ),
        ),
      ),
    ); // Scaffold
  }
}
