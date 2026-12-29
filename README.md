# Xeque-Bomba 2.5

## Contas e Elo oficial (faça isto primeiro)
1. **Um** PC (o seu): Configurações → **Ligar neste PC: sim**. Libere **TCP 47617** no firewall.
2. Os outros: Configurações → digite o IP virtual desse PC → **Conectar ao servidor**.
- Com o servidor, o nome é único e o Elo, o histórico e o selo GM são os dele. Sem ele, tudo é local e provisório.
- O PC do servidor precisa estar com o jogo aberto. Os dados ficam em `contas.json`, na pasta de preferências: faça cópia de segurança.
- A partida só conta no Elo se os dois estiverem conectados ao servidor. Se o perdedor não relatar, a vitória vale após 5 minutos (na próxima conexão ao servidor).
- O tráfego não é criptografado por si só (a VPN criptografa). Quem controla o PC do servidor, ou o anfitrião com um programa modificado, ainda consegue trapacear.
- Ao entrar no servidor pela primeira vez, o histórico local é substituído pelo oficial (cópia salva em `profile.json.antes-do-servidor`).

## Portas do anfitrião
TCP 47615 (sala), UDP 47616 (busca automática), TCP 47617 (só no PC do servidor de contas).

## Novidades
- Interface roxa, logo, perfil com nome permanente, emojis do jogo e do teclado, estatísticas, conquistas e selo GM.
- Três modos: Xadrez clássico, Xeque-Bomba e **Campo minado cooperativo** (2 a 4; Criar sala → Campo cooperativo; turnos de 5 min; até 1000 bombas; vence ao abrir todas as casas seguras).
- Busca automática de salas, com convite manual como alternativa.
- Configurações → **Personalização**: 8 tabuleiros, 8 conjuntos de peças (combináveis entre si, incluindo Duelo, Kids, Reykjavík 72 e Mármore & Ouro) e 4 tamanhos. O conjunto GM exige 2500 de Elo.

## Pasta Dev (não envie a ninguém)
Versão com o comando `Ctrl+Alt+9` (Elo 2500 + GM, só na conta `minesth90`). Para valer no servidor, o servidor também precisa ser ligado pela versão Dev.

## Ainda não incluído
Amigos e desafios (a seu pedido). Os dois jogadores precisam usar esta versão.

Xadrez + Campo Minado para 2 jogadores, direto entre os computadores (Radmin VPN, ZeroTier ou LAN).
Aplicativo nativo: sem site, sem navegador, sem servidor externo, sem instalar nada.

## 1. Extrair
Extraia o ZIP **inteiro** (botão direito → Extrair tudo). Não abra de dentro do ZIP.

## 2. Windows 10/11 (64 bits)
Dois cliques em `Windows\iniciar.bat` ou em `Windows\Xeque-Bomb.exe`.
O executável não é assinado digitalmente: se o SmartScreen aparecer, clique em **Mais informações → Executar assim mesmo**. Antivírus também podem estranhar um .exe novo e sem assinatura.

## 3. Linux (64 bits: Ubuntu, Mint, Debian, Fedora...)
    cd Xeque-Bomb/Linux
    bash iniciar.sh
Para abrir com dois cliques: `chmod +x iniciar.sh Xeque-Bomb` e, no gerenciador de arquivos, permita "executar como programa".
Precisa apenas de sessão gráfica X11 ou Wayland com XWayland. Para som: `pw-play`, `paplay` ou `aplay` (pacote `alsa-utils`).

## 4. Radmin VPN (só Windows)
1. Os dois instalam o Radmin VPN (https://www.radmin-vpn.com/).
2. Um cria uma rede (Rede → Criar rede) e o outro entra com o mesmo nome e senha.
3. Os dois devem aparecer online. O IP do host começa com `26.`.

**Jogador no Linux:** o Radmin VPN não tem versão oficial para Linux. Para Windows × Linux, use ZeroTier nos dois.

## 5. ZeroTier (Windows e Linux)
1. Crie uma conta em https://my.zerotier.com e uma rede.
2. Os dois instalam o ZeroTier. Linux: instruções em https://www.zerotier.com/download/
3. Entrar na rede: Windows pelo ícone da bandeja (Join network); Linux com `sudo zerotier-cli join ID_DA_REDE`.
4. No painel da rede, marque os dois aparelhos como autorizados.

## 6. Criar uma sala (host)
Menu **Criar sala** → escolha modo, tempo, incremento, minas, cor, nome e porta → **Criar sala**.
A sala mostra IP, porta e código. **Copiar convite** copia tudo de uma vez.
Quando o amigo aparecer conectado, clique em **Iniciar partida**.

## 7. Entrar em uma sala
Menu **Entrar em sala** → **Colar convite** (ou digite IP, porta e código) → **Conectar**.

## 8. Descobrir o IP virtual
- O próprio jogo lista os IPs na sala de espera.
- Radmin: aparece no topo da janela do Radmin.
- ZeroTier: `sudo zerotier-cli listnetworks` (Linux) ou no painel my.zerotier.com.

## 9. Porta
Padrão: **47615/TCP**. Se estiver ocupada, use outra (entre 1024 e 65535) e informe ao amigo.
Com VPN **não é preciso** redirecionar portas no roteador.

## 10. Firewall (só o host precisa liberar)
**Windows:** na primeira sala, clique em **Permitir acesso** e marque redes privadas **e públicas** (a VPN costuma ser tratada como pública). Ou, no Prompt como administrador:

    netsh advfirewall firewall add rule name="Xeque-Bomb" dir=in action=allow protocol=TCP localport=47615

**Ubuntu/Mint/Debian com ufw:** `sudo ufw allow 47615/tcp`

**Fedora (firewalld):** `sudo firewall-cmd --add-port=47615/tcp --permanent && sudo firewall-cmd --reload`

| Mensagem | O que conferir |
|---|---|
| Endereço IP inválido | Digite os 4 números do IP |
| Conexão recusada | Sala criada? Porta igual nos dois? |
| Rede inacessível | VPN ligada nos dois |
| Sem resposta | Host online, mesma rede VPN, firewall do host |
| Código incorreto | Código da sala atual (muda a cada sala) |

Teste a VPN com `ping IP_DO_HOST`.

## 11. Compilar novamente
Instale o Go 1.22+ (https://go.dev/dl/).
- Linux (gera as duas versões): `sh build/build.sh`
- Windows: dois cliques em `build\build.bat`

## 12. Atualizar
Apague a pasta antiga e extraia o ZIP novo. **Os dois jogadores devem usar a mesma versão.**
Preferências e perfil (`profile.json`) ficam em `%AppData%\xeque-bomb\` (Windows) ou `~/.config/xeque-bomb/` (Linux).

## Regras do Xeque-Bomb
- Minas só em casas vazias no início (fileiras 3 a 6); máximo de 30.
- Casa segura mostra o número de minas vizinhas para os dois; zeros se expandem.
- Peça que entra numa mina é destruída. A cratera fica segura depois, e os números não mudam.
- **Rei:** nunca é destruído; ele desarma a mina em que pisar.
- **Proteção do rei:** se, sem a peça destruída, seu rei ficaria em xeque, a jogada é recusada (sem gastar a vez). Consequência dessa regra: quem tentou fica sabendo que há mina ali. O adversário não é avisado.
- Os destaques de lances ignoram as minas, para não entregar onde estão.
- Se não restar nenhum lance possível, contando as minas, é xeque-mate (em xeque) ou afogamento.
- Empates: repetição (3x), 50 lances, material insuficiente, afogamento ou acordo.
- Queda de conexão: os relógios pausam e o jogo tenta reconectar. Após 3 minutos fora, o convidado perde por abandono. Se o convidado **fechar** o jogo, não consegue voltar à mesma partida. Se o host fechar, a partida termina.
- Revanche: os dois precisam pedir; as cores trocam.
- Controles: clique ou arraste; botão direito = bandeira; **F** inverte o tabuleiro; Esc cancela.

## Segurança
O host é a autoridade: valida lances e turnos, controla relógios, minas e bandeiras. O convidado nunca recebe a posição de minas escondidas nem as bandeiras do host.
Como o host roda o servidor no próprio computador, **não há proteção absoluta** contra um host que inspecione a memória do programa. A conexão do jogo não é criptografada por si só; dentro do Radmin/ZeroTier o tráfego passa pela VPN.

## Tecnologia e estrutura
Escrito em **Go**, no lugar de Python + PySide6: um único arquivo de poucos MB por sistema, pouca RAM, abertura imediata e compilação para Windows e Linux a partir do mesmo código. As regras de xadrez são próprias e conferidas por testes *perft*.

    source/main.go        entrada
    source/game/          xadrez + minas
    source/multiplayer/   protocolo, host e cliente TCP
    source/interface/     telas, tabuleiro, peças, sons
    source/platform/      janela Win32 e X11
    source/assets/        logo, fontes, peças SVG
    build/                scripts de compilação

## O que foi testado
**Testado em Linux (ambiente de desenvolvimento):** perft, minas e segurança do rei, partidas aleatórias, rede em localhost (turnos, duplicados, bandeiras privadas, vazamento de minas, relógio, queda e reconexão, revanche), fluxo completo pela interface, e o executável Linux num servidor X virtual com mouse, teclado, área de transferência e dois processos conectando.

**Ainda não testado:** o `.exe` em um Windows real (foi compilado por compilação cruzada), som, Radmin VPN, ZeroTier, partida Windows × Linux, gerenciadores de janela reais e distribuições específicas.
