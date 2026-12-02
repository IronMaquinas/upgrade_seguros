// lib/widgets/confirmar_exclusao.dart
// Etapa 29.2: confirmação padrão do SaaS antes de excluir foto/documento pelo "X"
// (mesmo texto e botões da abertura do sinistro).
import 'package:flutter/material.dart';

Future<bool> confirmarExclusao(
  BuildContext context, {
  String titulo = 'Remover foto',
  String mensagem = 'Tem certeza que deseja excluir esta foto?',
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(titulo),
      content: Text(mensagem),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Excluir', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );
  return ok == true;
}

/// Etapa 29.2: quadrado "carregando N fotos" mostrado no lugar das fotos que ainda estão
/// sendo compactadas (cada foto aparece assim que fica pronta).
class FotosCarregando extends StatelessWidget {
  final int pendentes;
  final double tamanho;
  const FotosCarregando({super.key, required this.pendentes, this.tamanho = 80});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5)),
          const SizedBox(height: 6),
          Text(
            pendentes == 1 ? 'Carregando 1 foto' : 'Carregando $pendentes fotos',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: Colors.blue.shade800),
          ),
        ],
      ),
    );
  }
}
