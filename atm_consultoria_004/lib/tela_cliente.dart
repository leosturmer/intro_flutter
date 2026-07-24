import 'package:flutter/material.dart';

class TelaCliente extends StatelessWidget {
  const TelaCliente({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Clientes"),
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Image.asset("assets/images/detalhe_cliente.png"),
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 10),
                    child: Text(
                      "Clientes",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 16),
                child: Text("Empresa de software XPTO", style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold
                ),),
              ),
              Text("Desenvolvimento de soluções tecnologicas sob medida"),

              Padding(
                padding: EdgeInsetsGeometry.only(top: 16),
                child: Text("Auditoria Contábil Silva", style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold
                ),),
              ),
              Text("Consultoria financeira e revisão de processos"),
            ],
          ),
        ),
      ),
    );
  }
}
