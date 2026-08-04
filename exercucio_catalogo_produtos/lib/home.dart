import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'produto.dart';
import 'dart:convert';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Future<List<Post>> _buscarProdutos() async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products"),
    );

    if (response.statusCode == 200) {
      final List dadosJson = json.decode(response.body);
      List<Post> listaProdutos = [];

      for (var item in dadosJson) {
        listaProdutos.add(Post.fromJson(item));
      }
      return listaProdutos;
    } else {
      throw Exception("Falha ao carregar produtos");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo de Produtos"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[600],
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<Post>>(
        future: _buscarProdutos(),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.none:
            case ConnectionState.waiting:
              return const Center(child: CircularProgressIndicator());

            case ConnectionState.active:
            case ConnectionState.done:
              if (snapshot.hasError) {
                return Center(
                  child: Text("Erro ao carregar. Valide a sua conexão."),
                );
              } else {
                final List<Post> lista = snapshot.data!;

                return ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: lista.length,
                  itemBuilder: (context, index) {
                    final Post post = lista[index];

                    return Card(
                      shadowColor: Colors.black,
                      child: Column(
                        mainAxisSize: .min,
                        children: <Widget>[
                          ListTile(
                            tileColor: Colors.grey.shade200,
                            selectedColor: Colors.purple.shade100,
                            shape: RoundedRectangleBorder(
                              // side: const BorderSide(color: Colors.cyan),
                              borderRadius: BorderRadius.circular(5),
                            ),

                            contentPadding: EdgeInsetsGeometry.all(16),
                            leading: Image.network(post.image),
                            title: Text(
                              post.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            subtitle: Text(
                              "R\$ ${post.price}",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.green.shade800,
                              ),
                            ),
                            trailing: Icon(
                              Icons.shopping_cart_outlined,
                              color: Colors.deepPurple.shade900,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
          }
        },
      ),
    );
  }
}
