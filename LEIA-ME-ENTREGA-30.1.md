# Entrega 30.1: "Carregando N fotos" em todo o app

**Base:** GitHub `6701c41` (Etapa 30).

## O pedido
Levar o carregamento das fotos do terceiro (cada foto aparece assim que fica pronta + quadrado "Carregando N fotos") para os outros lugares onde se carregam fotos.

## Onde mudou
| Tela | Antes | Agora |
|---|---|---|
| **Detalhe do sinistro → Adicionar Foto** | a tela inteira virava um "carregando" até a última foto subir | cada foto aparece assim que sobe + "Carregando N fotos" na galeria; a tela continua usável |
| **Cadastro do cliente → fotos do veículo** | nada aparecia até todas serem compactadas | cada foto aparece quando fica pronta + "Carregando N fotos" |
| **Ficha do cliente → Editar veículo** | **uma foto por vez**, sem aviso | **várias de uma vez**, cada uma aparece quando fica pronta + "Carregando N fotos" |

Nas três telas:
- **Salvar** com foto ainda carregando → aviso "Aguarde as fotos terminarem de carregar.", para nenhuma foto ficar para trás.
- **"X" de foto** no cadastro e na ficha do cliente agora pede confirmação (padrão do SaaS). No detalhe do sinistro a exclusão já pedia.
- Detalhe do sinistro: se alguma foto falhar ao subir, aparece "N fotos não subiram. Tente de novo." As outras não são perdidas.

## Onde não precisou mudar
Na **abertura do sinistro**, na **abertura e no detalhe da assistência** e na **assistência residencial**, as fotos já aparecem **na hora** em que são escolhidas, porque só são compactadas e enviadas ao salvar. Não há espera ao escolher.

## Conferência de que nada saiu
Comparei a lista de funções dos 3 arquivos antes e depois: são as mesmas (52, 26 e 16). Nenhuma funcionalidade foi removida.

## Arquivos (4)
- `lib/screens/claim_detail_screen.dart`
- `lib/screens/client_form_screen.dart`
- `lib/screens/client_detail_screen.dart`
- `README.md`

## Aplicar
```bash
cd ~/Projects/upgrade_seguros
unzip -o ~/Downloads/entrega-30.1.zip verificar-entrega.js
node verificar-entrega.js --antes        # 4 iguais ao GitHub 6701c41
unzip -o ~/Downloads/entrega-30.1.zip 'lib/*' README.md
node verificar-entrega.js --analyze      # ✓ Todos
```

## Testar (flutter run -d chrome)
1. **Sinistro** → Editar → Adicionar Foto → escolha várias → as fotos surgem uma a uma, com "Carregando N fotos"; a tela não trava. Tente Salvar no meio → aviso. Ao terminar, Salvar.
2. **Cliente** → novo/editar → veículo → adicionar várias fotos → mesmo comportamento; "X" pede confirmação.
3. **Ficha do cliente** → editar um veículo → agora dá para escolher **várias** fotos; mesmo comportamento; "X" pede confirmação.

## Publicar (depois de testar)
```bash
flutter clean && flutter pub get
flutter build web --release --pwa-strategy=none
firebase deploy --only hosting:app
```

## Commit
```bash
git add -A lib README.md
git commit -m "Entrega 30.1: Carregando N fotos nas fotos do sinistro e do veículo do cliente; confirmação no X"
GIT_ASKPASS= git push
```
