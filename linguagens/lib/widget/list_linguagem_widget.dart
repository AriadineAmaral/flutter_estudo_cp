import 'package:flutter/material.dart';
import 'package:linguagens/data/linguagem_repository.dart';
import 'package:linguagens/data/user_settings_repository.dart';
import 'package:linguagens/model/linguagem.dart';
import 'package:linguagens/screens/detail/detail_screen.dart';

class ListLinguagensWidget extends StatelessWidget {
  final VoidCallback onLinguagemSelecionada;

  const ListLinguagensWidget({super.key, required this.onLinguagemSelecionada});

  @override
  Widget build(BuildContext context) {
    final linguagemRepository = LinguagemRepository();
    final userSettingsRepository = UserSettingsRepository();

    return FutureBuilder<List<Linguagem>>(
      future: linguagemRepository.load(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text('Erro ao carregar linguagens: ${snapshot.error}'),
          );
        }
        final linguagens = snapshot.data ?? [];
        if (linguagens.isEmpty) {
          return const Center(child: Text('Nenhuma linguagem encontrada.'));
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(12),
          itemCount: linguagens.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final l = linguagens[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () async {
                  await userSettingsRepository.clearLinguagem();
                  await userSettingsRepository.addRecentLinguagem(l);
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(linguagem: l),
                    ),
                  );
                  if (context.mounted) {
                    onLinguagemSelecionada(); 
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Image.asset(
                        l.logo,
                        width: 56,
                        height: 56,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
