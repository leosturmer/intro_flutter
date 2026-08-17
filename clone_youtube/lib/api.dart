// import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:clone_youtube/modelo/video.dart';

const String CHAVE_YOUTUBE_API = "AIzaSyBzGGtPU8AfrIkCqw_RQ_RdNqFvrvBtrRI";
const String ID_CANAL = "UC-4NAdFIP6h9BmtGUFL94Pg";
const String API_BASE = "https://www.googleapis.com/youtube/v3/";

class Api {
  Future<List<Video>> pesquisar(String pesquisa) async {
    http.Response response = await http.get(
      Uri.parse(
        API_BASE +
            "search"
                "?part=snippet"
                "&type=video"
                "&maxResult=20"
                "&order=date"
                "&key=$CHAVE_YOUTUBE_API"
                "&channelId=$ID_CANAL"
                "&q=$pesquisa",
      ),
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> dadosJson = json.decode(response.body);

      List<Video> videos = dadosJson['items'].map<Video>((map) {
        return Video.fromJson(map);
      }).toList();

      // print("Resultado: ${dados["items"][0]["snippet"]}");

      return videos;
    } else {
      throw Exception(
        "Falha ao carregar vídeos. Código: ${response.statusCode}",
      );
    }
  }
}
