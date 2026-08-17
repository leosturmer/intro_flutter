import 'package:flutter/material.dart';
import 'package:clone_youtube/pesquisa/custom_search_delegate.dart';
import 'package:clone_youtube/telas/biblioteca.dart';
import 'package:clone_youtube/telas/emalta.dart';
import 'package:clone_youtube/telas/inicio.dart';
import 'package:clone_youtube/telas/inscricao.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _indiceAtual = 0;
  String _resultado = "";

  @override
  Widget build(BuildContext context) {
    // Criando instâncias das telas

    List<Widget> telas = [
      Inicio(pesquisa: _resultado),
      EmAlta(),
      Biblioteca(),
      Inscricao(),
    ];

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.grey),
        backgroundColor: Colors.white,
        title: Image.asset('assets/images/youtube.png', width: 98, height: 22),
        actions: <Widget>[
          // IconButton(
          //   icon: const Icon(Icons.videocam),
          //   onPressed: () {
          //     debugPrint("Ação: videocam");
          //   },
          // ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              String? resultado = await showSearch<String?>(
                context: context,
                delegate: CustomSearchDelegate(),
              );
              setState(() {
                _resultado = resultado ?? "";
              });
              print("Resultado digitado: ${resultado}");
            },
          ),
          // IconButton(
          //   icon: const Icon(Icons.account_circle),
          //   onPressed: () {
          //     debugPrint("Ação: account");
          //   },
          // ),
        ],
      ),
      body: Container(padding: EdgeInsets.all(16), child: telas[_indiceAtual]),

      // body: telas[_indiceAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (indice) {
          setState(() {
            _indiceAtual = indice;
          });
        },
        type: BottomNavigationBarType.fixed,
        fixedColor: Colors.red,
        items: [
          BottomNavigationBarItem(label: "Início", icon: Icon(Icons.home)),
          BottomNavigationBarItem(label: "Em Alta", icon: Icon(Icons.whatshot)),
          BottomNavigationBarItem(
            label: "Biblioteca",
            icon: Icon(Icons.folder),
          ),
          BottomNavigationBarItem(
            label: "Inscrição",
            icon: Icon(Icons.subscriptions),
          ),
        ],
      ),
    );
  }
}
