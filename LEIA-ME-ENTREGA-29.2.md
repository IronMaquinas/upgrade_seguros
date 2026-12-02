# Entrega 29.2: Fotos do terceiro (carregando e confirmação no "X")

**Base:** GitHub `3f327e9` (Etapa 29.1).

## Seus 2 pontos (padrões do SaaS)
1. **Carregamento visível.** Ao escolher várias fotos, cada uma aparece assim que fica pronta. Enquanto faltar alguma, um quadrado com indicador de progresso mostra **"Carregando N fotos"**. Se você clicar em Adicionar/Salvar antes de terminar, aparece o aviso **"Aguarde as fotos terminarem de carregar."**, para nenhuma foto ficar para trás.
2. **Confirmação no "X".** Excluir foto ou documento do terceiro agora pergunta "Tem certeza que deseja excluir esta foto?", com Cancelar / **Excluir** em vermelho, igual à abertura do sinistro. Vale nos 4 "X" que apagavam direto: fotos e documentos, ao adicionar e ao editar um terceiro.
   O modal virou um componente compartilhado (`lib/widgets/confirmar_exclusao.dart`), pronto para as próximas telas usarem o mesmo padrão.

## Sua pergunta: as fotos do sinistro têm os mesmos problemas?
Conferi todos os lugares do app onde se escolhe foto:
- **Compressão:** está ok em todos. Fotos do sinistro (abertura e detalhe), terceiros, danos, assistências e cliente passam pela compressão. A única que subia sem compressão era a do terceiro já cadastrado, corrigida na 29.1.
- **Uma foto sobrescrever outra:** as fotos do sinistro tinham **o mesmo risco**. Elas eram as únicas que iam para o Storage com o nome do arquivo; terceiros, transporte e veículos já usavam nome aleatório. Agora:
  - o compressor numera as fotos numa sequência única do app, e não mais por lote;
  - o upload das fotos do sinistro coloca um prefixo aleatório no nome, como os outros uploads.

  Testei o compressor compilado como no navegador: 20 fotos compactadas em seguida deram 20 nomes diferentes.
- **Foto pequena ampliada / foto ilegível sumindo:** corrigidos na 29.1. O compressor é o mesmo para o app inteiro, então a correção já vale para as fotos do sinistro.

## Arquivos (6)
- `lib/screens/claim_detail_screen.dart`
- `lib/widgets/confirmar_exclusao.dart` (**novo**)
- `lib/services/image_service_web.dart`
- `lib/services/image_service_mobile.dart`
- `lib/services/firestore_service.dart` (só o nome da foto do sinistro no upload)
- `README.md`

## Aplicar
```bash
cd ~/Projects/upgrade_seguros
unzip -o ~/Downloads/entrega-29.2.zip verificar-entrega.js
node verificar-entrega.js --antes        # 5 iguais ao GitHub 3f327e9 + 1 novo
unzip -o ~/Downloads/entrega-29.2.zip 'lib/*' README.md
node verificar-entrega.js --analyze      # ✓ Todos
```

## Testar (flutter run -d chrome)
1. Editar um terceiro → adicionar **muitas** fotos → o quadrado "Carregando N fotos" aparece, e as fotos surgem uma a uma.
2. Clique em Salvar no meio do carregamento → aviso "Aguarde as fotos terminarem de carregar."
3. Clique no "X" de uma foto → modal de confirmação → **Cancelar** mantém a foto, **Excluir** remove.
4. O mesmo "X" num documento do terceiro → confirmação.
5. Adicione fotos ao sinistro e confira que todas aparecem e nenhuma se repete.

## Publicar (depois de testar)
```bash
flutter clean && flutter pub get
flutter build web --release --pwa-strategy=none
firebase deploy --only hosting:app
```

## Commit
```bash
git add -A lib README.md
git commit -m "Entrega 29.2: fotos do terceiro com carregamento visível e confirmação no X; nomes únicos nas fotos do sinistro"
GIT_ASKPASS= git push
```
