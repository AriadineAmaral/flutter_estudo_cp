import 'package:flutter/material.dart';
import 'package:linguagens/model/linguagem.dart';
import 'package:linguagens/screens/detail/detail_screen.dart';
import 'package:linguagens/screens/home/home_screen.dart';

class Routes {
  static const String home = '/';
  static const String detail = '/detail';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case detail:
        final linguagem = settings.arguments as Linguagem;
        return MaterialPageRoute(
          builder: (_) => DetailScreen(linguagem: linguagem),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text('Rota não encontrada!'))),
        );
    }
  }
}
