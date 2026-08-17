import 'package:flutter/material.dart';
import 'package:clone_youtube/api.dart';
import 'package:clone_youtube/modelo/video.dart';
// import 'package:http/retry.dart';
import 'package:clone_youtube/telas/player.dart';

class Inicio extends StatefulWidget {
  final String pesquisa;

  const Inicio({super.key, required this.pesquisa});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  late Future<List<Video>> _futureVideos;

  @override
  void initState() {
    super.initState();

    _futureVideos = listarVideos(widget.pesquisa);
  }

  @override
  void didUpdateWidget(Inicio oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pesquisa != widget.pesquisa) {
      _futureVideos = listarVideos(widget.pesquisa);
    }
  }

  Future<List<Video>> listarVideos(String pesquisa) {
    Api api = Api();

    return api.pesquisar(pesquisa);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Video>>(
      future: _futureVideos,
      builder: (context, snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.none:
          case ConnectionState.waiting:
          case ConnectionState.active:
            return Center(child: CircularProgressIndicator());

          case ConnectionState.done:
            if (snapshot.hasData) {
              List<Video> videos = snapshot.data!;
              return ListView.separated(
                itemCount: videos.length,
                separatorBuilder: (context, index) =>
                    Divider(height: 2, color: Colors.grey),
                itemBuilder: (context, index) {
                  Video video = videos[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Player(video: video),
                        ),
                      );
                    },

                    child: Column(
                      children: <Widget>[
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(video.imagem!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        ListTile(
                          title: Text(video.titulo!),
                          subtitle: Text(video.canal!),
                        ),
                      ],
                    ),
                  );
                },
              );
            } else {
              return Center(child: Text("Nenhum dado a ser exibido"));
            }
        }
      },
    );
  }
}
