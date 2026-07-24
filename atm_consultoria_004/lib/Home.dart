import 'package:flutter/material.dart';
import 'tela_empresa.dart';
import 'tela_servico.dart';
import 'tela_cliente.dart';
import 'tela_contato.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  // Navegabilidade - funções que serão chamadas ao toque dos botões

  // Função que abre a página desejada recebe o "context" (localização da tela)

  void _abrirEmpresa(BuildContext context){
    // Navigator é o gerenciador de telas do Flutter;
    // "push" empilha a tela
    Navigator.push(
      context, // context informa onde a navegação está partindo
      // builder é uma função que retorna a tela que queremos abrir
      MaterialPageRoute(builder: (context) => const TelaEmpresa()),
    );
  } // _abrirEmpresa

  void _abrirServico(BuildContext context){
    Navigator.push(context,
      MaterialPageRoute(builder: (context) => const TelaServico()),
    );
  }

  void _abrirCliente(BuildContext context){
    Navigator.push(context,
      MaterialPageRoute(builder: (context) => const TelaCliente()),
    );
  }

  void _abrirContato(BuildContext context){
    Navigator.push(context,
      MaterialPageRoute(builder: (context) => const TelaContato()),
    );
  }
  // Layout
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('ATM Consultoria'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Container(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,

            children: <Widget>[
              Image.asset("assets/images/logo.png"),

              Padding(
                padding: EdgeInsets.only(top: 32),
                child: Row (
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _MenuButton(
                      // Passa o caminho da imagem específica do botão
                      imagePath: "assets/images/menu_empresa.png",
                      onTap: () => _abrirEmpresa(context),
                    ),
                    _MenuButton(
                      imagePath: "assets/images/menu_servico.png",
                      onTap: () => _abrirServico(context),
                    ), // _MenuButton
                  ],
                )
              ),

              Padding(
                  padding: EdgeInsets.only(top: 32),
                  child: Row (
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      _MenuButton(
                        imagePath: "assets/images/menu_cliente.png",
                        onTap: () => _abrirCliente(context),
                      ),
                      _MenuButton(
                        imagePath: "assets/images/menu_contato.png",
                        onTap: () => _abrirContato(context),
                      ), // _MenuButton
                    ],
                  )
                ),
              ],
            )
          ),
        );
      }
    }

    // criar a Calsse privada auxiliar dos botões

class _MenuButton extends StatelessWidget{
  // Variável imutável para guardar o caminho da imagem
  final String imagePath;

  // Função que não recebe e nem retorna nada
  // Isso faz com que o "() {}" passado anteriormente seja perfeitamente válido
  final VoidCallback onTap;

  // Construtor da classe exigindo imagePath e o onTap
    const _MenuButton({
      required this.imagePath,
      required this.onTap,
  });

  @override
  Widget build(BuildContext context){
    return GestureDetector(
      onTap: onTap,
      child: Image.asset(imagePath),
    ); // GestureDetector
  } // fim do build

} // _MenuButton
