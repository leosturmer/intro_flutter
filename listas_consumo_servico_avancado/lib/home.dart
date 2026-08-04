import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'post.dart';
import 'dart:convert';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final String _urlBase = "https://jsonplaceholder.typicode.com/";

  Future<List<Post>> _recuperarPostagens() async {
    http.Response response = await http.get(Uri.parse("$_urlBase/posts"));

    var dadosJson = json.decode(response.body);

    List<Post> postagens = [];

    for (var post in dadosJson) {
      Post p = Post(
        userId: post["userId"] as int,
        id: post["id"] as int,
        title: post["title"] as String,
        body: post["body"] as String,
      );

      // Post p = Post.fromJson(dadosJson);

      postagens.add(p);
    } // fecha laço for
    return postagens;
  } // _recuperarPostagens

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consumo de Serviço Avançado")),

      body: FutureBuilder<List<Post>>(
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
                  child: Text("Erro ao carregar dados. Verifique sua conexão."),
                );
              } else {
                final List<Post> lista = snapshot.data!;

                return ListView.builder(
                  itemCount: lista.length,
                  itemBuilder: (context, index) {
                    final Post post = lista[index];

                    return ListTile(
                      title: Text(post.title),
                      subtitle: Text("ID: ${post.id}"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    );
                  },
                );
              } // else
          } // switch
        }, // builder
      ),
    );
  }
}
