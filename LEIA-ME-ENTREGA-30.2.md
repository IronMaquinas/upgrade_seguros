# Entrega 30.2: Copiar o nº do registro do terceiro

**Base:** GitHub `087d15c` (Etapa 30.1).

## O problema
No detalhe do sinistro, em "Sinistro do terceiro", o **Nº do registro na seguradora do terceiro** parecia impossível de selecionar.

**Causa:** o texto já era selecionável, mas o fundo amarelo estava aplicado **na letra**. Esse fundo era pintado por cima do destaque azul da seleção, então a seleção acontecia sem aparecer.

## A correção
- O amarelo passou para a **caixa em volta** do número. Ao selecionar, o destaque azul aparece normalmente.
- Botão **copiar** ao lado do número: um clique copia e mostra "Número copiado", igual ao nº do registro do sinistro.

## Arquivos (2)
- `lib/screens/claim_detail_screen.dart`
- `README.md`

## Aplicar
```bash
cd ~/Projects/upgrade_seguros
unzip -o ~/Downloads/entrega-30.2.zip verificar-entrega.js
node verificar-entrega.js --antes        # 2 iguais ao GitHub 087d15c
unzip -o ~/Downloads/entrega-30.2.zip 'lib/*' README.md
node verificar-entrega.js --analyze      # ✓ Todos
```

## Testar
Abra um sinistro com terceiro que tenha o nº do registro:
1. Selecione o número com o mouse → o destaque aparece → Cmd+C → cole em outro lugar.
2. Clique no ícone de copiar → "Número copiado" → cole em outro lugar.

## Publicar
```bash
flutter clean && flutter pub get
flutter build web --release --pwa-strategy=none
firebase deploy --only hosting:app
```

## Commit
```bash
git add -A lib README.md
git commit -m "Entrega 30.2: nº do registro do terceiro selecionável + botão copiar"
GIT_ASKPASS= git push
```
