# Entrega 29: Detalhe do sinistro (terceiro e PDF)

**Base:** GitHub `a51ad67` (Etapa 28.12).

## Os 3 pedidos da sua cliente
1. **"Adicionar Terceiro" já na visualização**, sem precisar clicar em "Editar". O terceiro é salvo na hora, como antes. O botão fica na seção "Terceiros Envolvidos", para todo usuário logado.
2. **PDF do sinistro:**
   - **Nº do sinistro na seguradora (segurado):** antes aparecia como "Número de Controle"; agora tem o rótulo claro.
   - **Nº do sinistro na seguradora do terceiro:** aparece sempre em cada terceiro, em branco se não houver.
   - **CPF/CNPJ formatados** (000.000.000-00 / 00.000.000/0000-00) em cliente, terceiro, motoristas e vida.
   - **Seção do veículo segurado:** passa a trazer também o proprietário (CRLV) com CPF/CNPJ, o condutor com CPF e CNH, e o contato do sinistro com telefone. Antes esses dados não iam para o PDF.
3. **Terceiro: obrigatórios só nome e CPF/CNPJ.** O endereço passou a ser opcional e o CPF/CNPJ passou a ser obrigatório. Vale nos dois lugares que usam o mesmo formulário: a abertura (planilha) e o detalhe.

## Arquivos (4)
- `lib/screens/claim_detail_screen.dart`
- `lib/services/pdf_services.dart`
- `lib/widgets/terceiro_form.dart`
- `README.md`

Só o app muda: Functions e regras ficam como estão.

## Aplicar
```bash
cd ~/Projects/upgrade_seguros
unzip -o ~/Downloads/entrega-29.zip verificar-entrega.js
node verificar-entrega.js --antes        # 4 iguais ao GitHub a51ad67
unzip -o ~/Downloads/entrega-29.zip 'lib/*' README.md
node verificar-entrega.js --analyze      # ✓ Todos
```

## Testar (flutter run -d chrome)
1. Abra um sinistro **sem** clicar em Editar → "Adicionar Terceiro" aparece → cadastre só nome e CPF/CNPJ → salva e aparece na lista.
2. Tente salvar o terceiro sem CPF/CNPJ → "Campo obrigatório".
3. Gere o PDF de um sinistro com terceiro e confira:
   - "Nº do sinistro na seguradora (segurado)";
   - "Nº do sinistro na seguradora do terceiro" (em branco se não houver);
   - CPF/CNPJ com pontos e traço;
   - proprietário, condutor e contato do sinistro na seção do veículo.

## Publicar (depois de testar)
```bash
flutter clean && flutter pub get
flutter build web --release --pwa-strategy=none
firebase deploy --only hosting:app
```

## Commit
```bash
git add -A lib README.md
git commit -m "Entrega 29: Adicionar Terceiro sem Editar; terceiro só nome e CPF/CNPJ obrigatórios; PDF com nºs do sinistro e CPF/CNPJ formatado"
GIT_ASKPASS= git push
```
