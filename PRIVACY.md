# Privacy policy: CONTAD Desk

**English** · [Português](#português)

CONTAD Desk connects only to the server operated by CONTAD, **`desk.contadsrv.tech`** (ID/rendezvous ports 21115-21116 and relay port 21117), and, during a session, directly to the computer on the other side of that session. It does **not** contact the public RustDesk servers, sends no telemetry, and does not check for updates online (that function is disabled).

| Data | Where it goes | Why |
|---|---|---|
| Device ID, device public key, a random device UUID, IP address and port | CONTAD's server (`desk.contadsrv.tech`) | to register the computer so a technician can reach it, and to relay the connection when a direct one is not possible |
| Screen image, keyboard and mouse events, clipboard and files (only if allowed in the session window) | the technician's computer, end-to-end encrypted; through CONTAD's relay when needed | to provide the remote support the user asked for |
| Computer name, user name and operating system | the technician's computer, at session start | to identify the computer being supported |

- Nothing is recorded. Session recording is disabled.
- A session only starts when the user gives the technician the ID and the one-time password, which changes after every session. The user can end the session at any time.
- CONTAD keeps an access log (date, time, technician, computer) under the Brazilian data protection law (LGPD).
- Uninstall: the client build runs without installation; delete the file and the folder `%APPDATA%\ContadDesk`. If it was installed, remove it in Windows *Settings → Apps*.
- Contact: CONTAD (see https://desk.contadsrv.tech).

## Português
O CONTAD Desk só se conecta ao servidor da CONTAD, **`desk.contadsrv.tech`**, e, durante o atendimento, ao computador do outro lado da sessão. Ele não fala com os servidores públicos do RustDesk, não envia telemetria e não verifica atualizações na internet.

O que é transmitido:
- ao servidor da CONTAD: o ID, a chave pública e um identificador aleatório do aparelho, além de IP e porta, para registrar o computador e retransmitir a conexão quando preciso;
- ao computador do técnico, com criptografia de ponta a ponta: a imagem da tela, teclado e mouse, e área de transferência e arquivos só se permitidos na janela da sessão. O nome do computador, o usuário e o sistema vão no início do atendimento.

Nada é gravado. O acesso só começa com o ID e a senha de uso único informados pelo próprio usuário, e ele pode encerrar a qualquer momento. A CONTAD mantém registro de acesso (data, hora, técnico, computador), conforme a LGPD.

Para desinstalar: apague o arquivo e a pasta `%APPDATA%\ContadDesk`. Se o programa foi instalado, remova em *Configurações → Aplicativos*.
