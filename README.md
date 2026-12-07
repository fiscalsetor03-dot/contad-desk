# CONTAD Desk

**English** · [Português](#português)

CONTAD Desk is a remote support tool used by CONTAD, an accounting firm in Brazil, to help its clients. It is a visible fork of [RustDesk](https://github.com/rustdesk/rustdesk) 1.5.3 (AGPL-3.0), rebranded and pre-configured to use only CONTAD's own self-hosted RustDesk server (`desk.contadsrv.tech`). It never contacts the public RustDesk servers.

- **Client build** (`contad-desk-cliente-*.exe`): runs without installation. It can only *receive* connections, shows an ID and a one-time password that changes after every session, and records nothing. The user can end the session at any time.
- **Team build** (`contad-desk-equipe-*.exe`): used by CONTAD technicians. It can only *start* connections and opens in view-only mode by default.

| | |
|---|---|
| Downloads | [Releases](https://github.com/fiscalsetor03-dot/contad-desk/releases) and https://desk.contadsrv.tech |
| Code signing policy | [CODE_SIGNING_POLICY.md](CODE_SIGNING_POLICY.md) |
| Privacy policy | [PRIVACY.md](PRIVACY.md) |
| What was changed from RustDesk | [CONTAD-MODIFICACOES.md](CONTAD-MODIFICACOES.md) |
| License | [GNU AGPL-3.0](LICENCE) (unchanged from upstream) |
| Upstream README | [README-RUSTDESK.md](README-RUSTDESK.md) |

**Build.** Every binary is built from this repository by GitHub Actions (workflow `CONTAD Desk - build`, `.github/workflows/contad-desk.yml`). The workflow applies `res/contad/aplicar.sh` (server, public key, name, icons) on top of the upstream source. Release tags are named `contad-<upstream version>-<n>`.

Free code signing provided by SignPath.io, certificate by SignPath Foundation (once the project is accepted; see the [code signing policy](CODE_SIGNING_POLICY.md)).

"RustDesk" and the RustDesk logo are trademarks of their respective owners. CONTAD Desk is not affiliated with or endorsed by RustDesk.

---

## Português

O CONTAD Desk é a ferramenta de suporte remoto que a CONTAD, escritório de contabilidade no Brasil, usa para atender seus clientes. É um fork visível do [RustDesk](https://github.com/rustdesk/rustdesk) 1.5.3 (AGPL-3.0), com a marca da CONTAD, configurado para usar só o servidor RustDesk próprio da CONTAD (`desk.contadsrv.tech`). Ele nunca fala com os servidores públicos do RustDesk.

- **Versão cliente** (`contad-desk-cliente-*.exe`):
  - roda sem instalar e só *recebe* conexões;
  - mostra um ID e uma senha de uso único, que muda a cada sessão;
  - não grava nada, e o usuário pode encerrar o acesso a qualquer momento.
- **Versão equipe** (`contad-desk-equipe-*.exe`): usada pelos técnicos da CONTAD. Ela só *inicia* conexões e abre em modo "só ver".

Downloads, política de assinatura, privacidade, modificações e licença estão na tabela acima. Cada binário é compilado a partir deste repositório pelo GitHub Actions.

"RustDesk" e o logotipo RustDesk são marcas dos seus titulares. O CONTAD Desk não tem vínculo com a RustDesk nem o endosso dela.
