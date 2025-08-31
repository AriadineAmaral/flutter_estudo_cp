import 'package:flutter/material.dart';
import 'package:linguagens/data/linguagem_repository.dart';
import 'package:linguagens/data/user_settings_repository.dart';
import 'package:linguagens/model/linguagem.dart';
import 'package:linguagens/widget/list_linguagem_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final userSettingsRepository = UserSettingsRepository();
  final linguagemRepository = LinguagemRepository();
  Future<Linguagem?>? _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _future = userSettingsRepository.getLinguagem();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Linguagens de Programação')),
      body: FutureBuilder<Linguagem?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final linguagem = snapshot.data;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      'Última linguagem visualizada',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 25),
                    linguagem == null
                        ? Text(
                            'Você ainda não demonstrou interesse por nenhuma linguagem.\nConfira a lista disponível!',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          )
                        : Column(
                            children: [
                              Image.asset(
                                linguagem.logo,
                                width: 100,
                                height: 100,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 15),

                              Text(
                                linguagem.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),

                    const SizedBox(height: 24),
                    const Text(
                      'Todas as linguagens disponíveis',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    ListLinguagensWidget(
                      onLinguagemSelecionada: () {
                        setState(_reload);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
