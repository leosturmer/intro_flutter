import 'package:flutter/material.dart';

// Importa o pacote "http" para fazer as requisições de rede
// As 'http' criam um apelido, permitindo chamar funções como "http.get" invés do nome completo
// Informar versão do HTTP nas dependencies do pubspec.yaml (linha 30) =: http: ^<versão>
// Verificar a versão do http -> https://pub.dev/packages/http
import 'package:http/http.dart' as http;

// Importa a biblioteca 'convert' do dart, necessária para transformar o texto JSON em um Mapa (dict) do dart
import 'dart:convert';

class Home extends StatefulWidget {
  const Home({super.key});

  // Metodo que cria o estado - parte que guarda os dados
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Variável que guarda o preço. Começa com '0' e será atualizada

  String _preco = '0';

  // Função assincrona que (async) que busca o preço na internet
  // async permite usar o awai dentro dela, pausando a execução até a resposta chegar sen travar o app

  Future<void> _recuperarPreco() async {
    String url = "https://blockchain.info/ticker";

    http.Response response = await http.get(Uri.parse(url));

    Map<String, dynamic> retorno = json.decode(response.body);

    setState(() {
      _preco = retorno["BRL"]["buy"].toString();
    });

    print("Resultado: R\$ ${retorno['BRL']['buy']}");
  }

  /// _recuperarPreco

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(32),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: <Widget>[
              Image.asset('assets/images/bitcoin.png'),

              Padding(
                padding: const EdgeInsetsGeometry.only(top: 30, bottom: 30),

                child: Text(
                  "R\$ $_preco",
                  style: const TextStyle(fontSize: 35),
                ),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.fromLTRB(30, 15, 30, 15),
                ),
                onPressed: _recuperarPreco,
                child: const Text(
                  "Atualizar",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
