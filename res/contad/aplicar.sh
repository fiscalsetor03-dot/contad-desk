#!/usr/bin/env bash
# CONTAD Desk: aplica servidor, chave pública, nome e ícones antes de compilar.
# Roda no GitHub Actions (passo "CONTAD Desk - servidor, chave e marca") ou à mão na raiz do fork.
# Entradas (segredos do repositório, nunca em arquivo): CONTAD_SERVIDOR, CONTAD_CHAVE_PUB; CONTAD_VARIANTE=cliente|equipe.
set -euo pipefail
cd "$(dirname "$0")/../.."

: "${CONTAD_SERVIDOR:?defina o segredo CONTAD_SERVIDOR (ex.: desk.contadsrv.tech)}"
: "${CONTAD_CHAVE_PUB:?defina o segredo CONTAD_CHAVE_PUB (conteúdo de id_ed25519.pub do hbbs)}"
CONTAD_SERVIDOR="$(printf '%s' "$CONTAD_SERVIDOR" | tr -d '[:space:]')"
CONTAD_CHAVE_PUB="$(printf '%s' "$CONTAD_CHAVE_PUB" | tr -d '[:space:]')"
VAR="${CONTAD_VARIANTE:-cliente}"
[[ "$VAR" == cliente || "$VAR" == equipe ]] || { echo "CONTAD_VARIANTE inválida: $VAR"; exit 1; }
[[ "$CONTAD_SERVIDOR" =~ ^[a-z0-9.-]+$ ]] || { echo "CONTAD_SERVIDOR inválido"; exit 1; }
# chave pública Ed25519 em base64 = 44 caracteres terminando em '='
[[ "$CONTAD_CHAVE_PUB" =~ ^[A-Za-z0-9+/]{43}=$ ]] || { echo "CONTAD_CHAVE_PUB não parece uma chave pública do hbbs"; exit 1; }

CFG=libs/hbb_common/src/config.rs
# 1) sem servidores públicos da RustDesk: o padrão compilado passa a ser o servidor CONTAD
sed -i -E "s|^pub const RENDEZVOUS_SERVERS: &\[&str\] = &\[.*\];|pub const RENDEZVOUS_SERVERS: \&[\&str] = \&[\"${CONTAD_SERVIDOR}\"];|" "$CFG"
sed -i -E "s|^pub const RS_PUB_KEY: &str = \".*\";|pub const RS_PUB_KEY: \&str = \"${CONTAD_CHAVE_PUB}\";|" "$CFG"
# 2) nome interno sem espaço (vira pasta de configuração, serviço do Windows e esquema contaddesk://)
sed -i 's|RwLock::new("RustDesk".to_owned())|RwLock::new("ContadDesk".to_owned())|' "$CFG"
sed -i 's|RwLock::new("com.carriez".to_owned())|RwLock::new("br.com.contad".to_owned())|' "$CFG"
grep -qF "pub const RENDEZVOUS_SERVERS: &[&str] = &[\"${CONTAD_SERVIDOR}\"];" "$CFG" \
  && grep -qF "pub const RS_PUB_KEY: &str = \"${CONTAD_CHAVE_PUB}\";" "$CFG" \
  && grep -qF 'RwLock::new("ContadDesk".to_owned())' "$CFG" \
  && grep -qF 'RwLock::new("br.com.contad".to_owned())' "$CFG" \
  && ! grep -q 'rs-ny.rustdesk.com' "$CFG" \
  && ! grep -q 'OeVuKk5nlHiXp' "$CFG" \
  || { echo "falhou a troca em $CFG (a RustDesk mudou o arquivo?)"; exit 1; }

# 3) configuração embutida da variante (lida por load_custom_client em src/common.rs)
sed -e "s|__CONTAD_SERVIDOR__|${CONTAD_SERVIDOR}|g" -e "s|__CONTAD_CHAVE_PUB__|${CONTAD_CHAVE_PUB}|g" \
  "res/contad/custom.${VAR}.json" > res/contad/custom.json
! grep -q "__CONTAD_" res/contad/custom.json || { echo "sobrou marcador em custom.json"; exit 1; }
# o Rust encerra o programa se este JSON não fizer parse; aqui a falha aparece já no build
python3 - "$CONTAD_SERVIDOR" "$CONTAD_CHAVE_PUB" "$VAR" <<'PY' || { echo "custom.json inválido"; exit 1; }
import json, sys
srv, chave, var = sys.argv[1:4]
d = json.load(open("res/contad/custom.json", encoding="utf-8"))
o = d["override-settings"]
assert d["app-name"] == "ContadDesk"
assert d["conn-type"] == ("incoming" if var == "cliente" else "outgoing")
assert o["key"] == chave and o["custom-rendezvous-server"] == srv and o["relay-server"] == srv
assert o.get("api-server", "") == ""
PY

# 4) ícones CONTAD por cima dos da RustDesk
I=res/contad/icones
cp "$I/icon.ico" res/icon.ico; cp "$I/tray-icon.ico" res/tray-icon.ico; cp "$I/icon.png" res/icon.png
cp "$I/32x32.png" res/32x32.png; cp "$I/64x64.png" res/64x64.png; cp "$I/128x128.png" res/128x128.png
cp "$I/128x128@2x.png" res/128x128@2x.png; cp "$I/icon.svg" res/scalable.svg; cp "$I/icon.svg" flutter/assets/icon.svg
cp "$I/app_icon.ico" flutter/windows/runner/resources/app_icon.ico

echo "CONTAD Desk ($VAR): servidor e marca aplicados."
