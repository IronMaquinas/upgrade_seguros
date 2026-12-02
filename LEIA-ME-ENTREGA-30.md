# Entrega 30: Detalhe do sinistro com o visual da abertura (modo leitura)

**Base:** GitHub `352175c` (Etapa 29.2).

## O combinado
- **Só o modo de leitura** muda. O modo **Editar** fica exatamente como está.
- **Mesmas seções, mesma ordem**, incluindo Oficinas e todas as outras que só existem no detalhe.
- **Nenhuma funcionalidade removida.** Botões, ações, WhatsApp, abrir apólice, copiar número, terceiros, valores, fotos, vídeos, tarefas: tudo continua no mesmo lugar e funcionando igual. Só muda o desenho.

## O que muda no visual
1. **Seções:** mesmo cartão da abertura, com barra colorida à esquerda, cantos 10, sombra leve e título com ícone na cor da seção. O fundo colorido do cabeçalho saiu.
2. **Subtítulos** (Proprietário legal, Veículo, Motorista, Contato do sinistro, os blocos dos terceiros…): ícone e título na cor do grupo, como na abertura. A caixa colorida em volta saiu.
3. **Campos:** rótulo em cima e valor numa **caixa cinza**, igual aos campos da abertura. O valor continua **selecionável** para copiar. Campo vazio mostra "-" em cinza claro.

A **ficha do cliente** usa o mesmo componente de seção e **não muda**: o visual novo só liga no detalhe do sinistro.

## Arquivos (2)
- `lib/screens/claim_detail_screen.dart`
- `README.md`

## Aplicar
```bash
cd ~/Projects/upgrade_seguros
unzip -o ~/Downloads/entrega-30.zip verificar-entrega.js
node verificar-entrega.js --antes        # 2 iguais ao GitHub 352175c
unzip -o ~/Downloads/entrega-30.zip 'lib/*' README.md
node verificar-entrega.js --analyze      # ✓ Todos
git diff --stat                          # só claim_detail_screen.dart e README
```

## Testar (flutter run -d chrome)
Abra sinistros de ramos diferentes (Frota, Transporte, RCO, Residencial, Vidas) e confira:
1. Todas as seções de antes continuam lá, na mesma ordem.
2. Os botões e ações de cada seção funcionam: WhatsApp, abrir apólice, copiar nº, adicionar terceiro, lançamentos, fotos, vídeos, oficina.
3. Os campos aparecem em caixas cinza, lado a lado sem se encostar.
4. **Editar**: o modo de edição está igual a antes. Ao **Salvar** ou **Cancelar**, o visual novo volta.
5. Abra a **ficha de um cliente**: ela está igual a antes.

Se alguma coisa ficar apertada ou desalinhada num ramo específico, me mande o print que eu ajusto.

## Publicar (depois de testar)
```bash
flutter clean && flutter pub get
flutter build web --release --pwa-strategy=none
firebase deploy --only hosting:app
```

## Commit
```bash
git add -A lib README.md
git commit -m "Entrega 30: detalhe do sinistro (leitura) com o visual da abertura — só visual"
GIT_ASKPASS= git push
```
