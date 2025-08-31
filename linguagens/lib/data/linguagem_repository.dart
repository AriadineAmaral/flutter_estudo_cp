import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:linguagens/model/linguagem.dart';

class LinguagemRepository {
  final String assetPath;
  LinguagemRepository({this.assetPath = 'assets/data/linguagens.json'});
  Future<List<Linguagem>> load() async {
    final jsonStr = await rootBundle.loadString(assetPath);
    final List<dynamic> list = jsonDecode(jsonStr);
    return list
        .map((e) => Linguagem.fromJson(e)).toList();
  }


  
}
