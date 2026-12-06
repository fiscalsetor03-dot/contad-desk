# CONTAD Desk: versão modificada do RustDesk

Este repositório é uma versão modificada do RustDesk (https://github.com/rustdesk/rustdesk), da tag 1.5.3.
Licença: GNU Affero General Public License v3.0 (arquivo LICENCE, inalterado). Os avisos de copyright originais foram mantidos.
"RustDesk" e o logotipo RustDesk são marcas dos seus titulares. O CONTAD Desk não é um produto da RustDesk nem tem o endosso dela.

## O que a CONTAD mudou (dezembro de 2026)
- `src/common.rs`: o cliente lê a configuração embutida `res/contad/custom.json` em vez do `custom.txt` assinado.
- `res/contad/` (novo): `aplicar.sh` troca servidor, chave pública, nome interno e ícones antes da compilação; `custom.cliente.json` e `custom.equipe.json` definem as duas variantes; `icones/` traz a marca CONTAD.
- `libs/hbb_common/src/config.rs` (submódulo, alterado na compilação por `aplicar.sh`): servidor e chave padrão da CONTAD, nome `ContadDesk`.
- `Cargo.toml` e `flutter/windows/runner/Runner.rc`: nome, descrição e empresa do executável.
- `.github/workflows/flutter-build.yml`: só Windows x64, entrada `contad-variant`, nome final `contad-desk-*` e SHA-256; `.github/workflows/contad-desk.yml` (novo).

## Código-fonte
O código-fonte completo de cada versão distribuída fica nesta página, na tag com o mesmo nome do instalador (ex.: `contad-1.5.3-1`).
