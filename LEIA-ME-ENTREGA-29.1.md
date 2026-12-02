# Entrega 29.1: Fotos do terceiro (várias de uma vez, compactadas)

**Base:** GitHub `2ee6ace` (Etapa 29).

## O pedido
No detalhe do sinistro, as fotos de um terceiro **já cadastrado** (botão de editar o terceiro) entravam **uma por vez**.

## O que mudou
- Agora dá para selecionar **várias fotos de uma vez**, como já acontecia no "Adicionar Terceiro".

## A conferência da compressão (você pediu para confirmar)
Encontrei 4 problemas e corrigi todos:
1. **As fotos novas de um terceiro já cadastrado subiam sem compressão**, no tamanho original. Agora passam pela mesma compressão das outras telas: no máximo 1024 px de largura, JPG qualidade 50.
2. **Uma foto podia sobrescrever outra.** Toda foto compactada recebia o nome `compressed_<milissegundo>.jpg`, e duas fotos compactadas no mesmo milissegundo iam para o mesmo arquivo no Storage. Agora cada foto do lote tem número próprio.
3. **Foto pequena era ampliada** para 1024 px e ficava maior. Agora ela só é reduzida, nunca ampliada.
4. **No celular**, uma foto que não dava para ler sumia sem aviso, e a foto compactada chegava ao upload sem nome. Agora a foto é mantida, e o upload dá nome único a qualquer foto sem nome.

**Teste real do compressor** (o mesmo código do app, rodado aqui):

| Foto | Antes | Depois |
|---|---|---|
| 4000×3000 | 7.182 KB | 334 KB (1024×768) |
| 3000×4000 (retrato) | 7.170 KB | 517 KB (1024×1365) |
| 640×480 | 185 KB | 57 KB (640×480, sem ampliar) |

## Arquivos (5)
- `lib/screens/claim_detail_screen.dart`
- `lib/services/image_service_web.dart`
- `lib/services/image_service_mobile.dart`
- `lib/services/firestore_service.dart` (só o nome da foto no upload)
- `README.md`

Só o app muda.

## Aplicar
```bash
cd ~/Projects/upgrade_seguros
unzip -o ~/Downloads/entrega-29.1.zip verificar-entrega.js
node verificar-entrega.js --antes        # 5 iguais ao GitHub 2ee6ace
unzip -o ~/Downloads/entrega-29.1.zip 'lib/*' README.md
node verificar-entrega.js --analyze      # ✓ Todos
```

## Testar (flutter run -d chrome)
1. Abra um sinistro com terceiro → editar o terceiro → "Adicionar" foto → selecione **várias** → todas aparecem.
2. Salve. No Firebase Console → Storage, na pasta de fotos do sinistro, os arquivos novos se chamam `compressed_<número>_1.jpg`, `_2.jpg`… e têm poucas centenas de KB cada.
3. Abra as fotos no detalhe: todas diferentes, nenhuma repetida.

## Publicar (depois de testar)
```bash
flutter clean && flutter pub get
flutter build web --release --pwa-strategy=none
firebase deploy --only hosting:app
```

## Commit
```bash
git add -A lib README.md
git commit -m "Entrega 29.1: fotos do terceiro várias de uma vez e compactadas; compressor com nome único e sem ampliar"
GIT_ASKPASS= git push
```
