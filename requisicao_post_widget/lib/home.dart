import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'post.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final String _urlBase = "https://jsonplaceholder.typicode.com";

  Future<List<Post>> _recuperarPostagens() async {
    http.Response response = await http.get(Uri.parse("$_urlBase/posts"));
    var dadosJson = json.decode(response.body);

    List<Post> postagens = [];

    for (var post in dadosJson) {
      postagens.add(Post.fromJson(post));
    }

    return postagens;
  }

  Future<void> _post() async {
    Map<String, dynamic> dadosParaEnviar = {
      "userID": 120,
      "id": null,
      "titulo": "Título da nova postagem via Flutter",
      "body": "Este é o corpo da postagem criada pelo app",
    };

    // Convertendo o Map do Dart em uma String JSON
    String corpoJson = json.encode(dadosParaEnviar);

    // Fazendo a requisição POST
    http.Response response = await http.post(
      Uri.parse("$_urlBase/posts"),
      headers: {
        // Informando ao servidor que estamos enviando os dados no formato JSON
        "Content-type": "application/json; charset=UTF-8",
      },
      body: corpoJson,
    );

    // Exibindo dados no console para depuração
    print("Status Code: ${response.statusCode}");
    print("Resposta do Servidor ${response.body}");
  }

  // Para próximas aulas

  void _put() {
    print("Método PUT será implementado nas próximas aulas");
  }

  void _patch() {
    print("Método PATCH será implementado nas próximas aulas");
  }

  void _delete() {
    print("Método PUT será implementado nas próximas aulas");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Consumo de Serviço Avançado")),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _post,
                  child: const Text("Salvar (POST)"),
                ),
                ElevatedButton(
                  onPressed: _put,
                  child: const Text("Atualizar (PUT)"),
                ),
                ElevatedButton(
                  onPressed: _delete,
                  child: const Text("Remover (DELETE)"),
                ),
              ],
            ),

            Expanded(
              child: FutureBuilder<List<Post>>(
                future: _recuperarPostagens(),
                builder: (context, snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.none:
                    case ConnectionState.waiting:
                      return const Center(child: CircularProgressIndicator());

                    case ConnectionState.active:
                    case ConnectionState.done:
                      if (snapshot.hasError) {
                        return const Center(
                          child: const Text(
                            "Erro ao carregar dados. Verifique sua conexão.",
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        );
                      } else {
                        final List<Post> lista = snapshot.data!;

                        return ListView.builder(
                          itemCount: lista.length,
                          itemBuilder: (context, index) {
                            final post = lista[index];

                            return ListTile(
                              title: Text(post.title),
                              subtitle: Text("ID: ${post.id}"),
                              leading: const CircleAvatar(
                                child: Icon(Icons.article),
                              ),
                            );
                          },
                        );
                      }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
