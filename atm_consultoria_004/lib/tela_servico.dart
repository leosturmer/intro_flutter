import 'package:flutter/material.dart';

class TelaServico extends StatelessWidget {
  const TelaServico({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text ("Serviços"),
        backgroundColor: Colors.cyan[300],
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
                  Image.asset("assets/images/detalhe_servico.png"),
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 10),
                    child: Text(
                      "Nossos serviços",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              // ---- Início da lista de serviços ----

              Padding(
                padding: EdgeInsetsGeometry.only(top: 16),
                child: Text("Constultoria empresarial"),
              ),

              Padding(
                padding: EdgeInsetsGeometry.only(top: 8),
                child: Text("Cálculo de preços"),
              ),

              Padding(
                padding: EdgeInsetsGeometry.only(top: 8),
                child: Text("Acompanhamento de projetos"),
              ),

              Padding(
                padding: EdgeInsetsGeometry.only(top: 8),
                child: Text("Treinamento de equipes"),
              ),
            ],
          ),
        ),
      ),
    );
  } // build
} // TelaServico

