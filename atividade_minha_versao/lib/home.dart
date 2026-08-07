import 'package:atividade_gerenciador_tarefas/detalhes_tarefa.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'tarefa.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class ExibirAlerta extends StatelessWidget {
  // final TextEditingController _textFieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Nova Tarefa:"),
      content: const TextField(
        // controller: ,
        autofocus: true,
        decoration: InputDecoration(hintText: "Nome da tarefa"),
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar', style: TextStyle(color: Colors.white)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),

          onPressed: () {
            // String textoDigitado = TextField();
            print("Texto digitado: ");
            TextEditingController().clear();
            Navigator.pop(context);
          },
          child: const Text("Salvar", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class _HomeState extends State<Home> {
  final String _urlBase = "https://jsonplaceholder.typicode.com";

  Future<List<Post>> _listarPosts() async {
    final response = await http.get(Uri.parse("$_urlBase/todos"));

    if (response.statusCode == 200) {
      List<dynamic> dadosJson = json.decode(response.body);

      // Mapeia cada elemento da lista JSON para o objeto Post
      return dadosJson.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception("Falha na requisição. Código: ${response.statusCode}");
    }
  }

  Future<void> _post() async {
    Post novoPost = const Post(
      userId: 120,
      id: null,
      title: "Novo título via POST",
      completed: true,
    );

    String corpoJson = json.encode(novoPost);
    final response = await http.post(
      Uri.parse("$_urlBase/todos"),
      headers: {"Content-type": "application/json; charset=UTF-8"},
      body: corpoJson,
    );

    print("POST - Status: ${response.statusCode}");
    print("POST - Resposta: ${response.body}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gerenciador de tarefas - Home")),

      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (context) {
                    return ExibirAlerta();
                  },
                ),
                child: const Text(
                  "Nova Tarefa",
                  style: TextStyle(color: Colors.purple),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: FutureBuilder<List<Post>>(
                future: _listarPosts(),
                builder: (context, snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.none:
                    case ConnectionState.waiting:
                      return const Center(child: CircularProgressIndicator());

                    case ConnectionState.active:
                    case ConnectionState.done:
                      if (snapshot.hasError) {
                        return const Center(
                          child: Text(
                            "Erro ao carregar dados.",
                            style: TextStyle(color: Colors.red),
                          ),
                        );
                      } else {
                        final List<Post> lista = snapshot.data!;

                        return ListView.builder(
                          itemCount: lista.length,
                          itemBuilder: (context, index) {
                            final Post post = lista[index];

                            final tituloTarefa = post.title.toString();
                            final idTArefa = post.id.toString();

                            return Card(
                              child: ListTile(
                                title: Text(
                                  post.title ?? "Sem nome",
                                  style: TextStyle(),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetalhesTarefa(
                                        id: idTArefa,
                                        title: tituloTarefa,
                                      ),
                                    ),
                                  );
                                },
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
        // ],
      ),
    );
    // );
  }
}
