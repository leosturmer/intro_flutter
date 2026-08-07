import 'package:flutter/material.dart';
import 'home.dart';
import 'detalhes_tarefa.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gerenciador de Tarefas',
      theme: ThemeData(primarySwatch: Colors.lightGreen),

      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        // '/detalhes': (context) => const DetalhesTarefa(),
      },

      // home: const Home(),
    );
  }
}
