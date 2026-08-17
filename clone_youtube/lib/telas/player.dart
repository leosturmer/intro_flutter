import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:clone_youtube/modelo/video.dart';

class Player extends StatefulWidget {
  final Video video;

  const Player({super.key, required this.video});

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.video.id ?? "",
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        controlsVisibleAtStart: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.video.titulo ?? "Player"),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
          ),
          ListTile(
            title: Text(widget.video.titulo ?? ""),
            subtitle: Text(videoCanal()),
          ),
        ],
      ),
    );
  }

  String videoCanal() => widget.video.canal ?? "";
}
