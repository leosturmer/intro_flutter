import 'package:flutter/material.dart';

class TelaEmpresa extends StatelessWidget {
  const TelaEmpresa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Definindo o fundo da tela
      backgroundColor: Colors.white,

      // Configurando a barra superior
      appBar: AppBar(
        title: const Text('Empresa'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      // Definindo o corpo principal da tela
      body: SingleChildScrollView(
        child: Container(
          // Espaçamento interno em todos os lados
          padding: const EdgeInsets.all(16),
          child: Column(
            // Alinhando horizontalmente à esquerda
            crossAxisAlignment: CrossAxisAlignment.start,

            // Início da lista de widgets de dentro da coluna
            children: <Widget>[
              // Organizando os filhos horizontalmente na linha
              Row(
                children: <Widget>[
                  Image.asset("assets/images/detalhe_empresa.png"),

                // Adiciona ume spaçamento apenas no lado esquerdo para separar a imagem, se houver, do texto
                  Padding(
                    padding: const EdgeInsetsGeometry.only(left: 10),
                    // Widget de texto sobre a empresa
                    child: Text(
                      "Sobre a empresa",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ],
              ),
              // Adicionando um espaço entre o título e o parágrafo
              Padding (
                padding: const EdgeInsetsGeometry.only(top: 16),

                // Widget de texto que exibe o parágrafo descrito
                child: Text(
                  // O dart permite quebrar strings longas em várias linhas usando aspas no final de cada uma e justa automaticamente em uma única frase

                    "A ATM Consultoria é uma empresa dedicada a oferecer as melhores soluções em consultoria empresarial. "
                        "Com anos de experiência no mercado, nossa missão é ajudar seu negócio a alcançar novos patamares "
                        "de sucesso e produtividade através de estratégias inovadoras e personalizadas.",

                  textAlign: TextAlign.justify,
                  ),
                ),
              ],
            ),
          ),
        ),
    ); // Scaffold
  } // Build
} // TelaEmpresa


