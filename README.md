# Xeque-Bomba 💣♟️

**Xadrez com campo minado.** Um jogo para Windows e Linux em que o tabuleiro esconde minas: além de atacar o rei adversário, você precisa descobrir onde é seguro pisar.

Joga-se direto entre os computadores (rede local, Radmin VPN ou ZeroTier) ou sozinho contra o bot. Sem site, sem navegador e sem instalação.

## Objetivo

Dar **xeque-mate** no rei adversário sem perder suas peças nas minas. Os números revelados mostram quantas minas há ao redor de cada casa: use a lógica do campo minado para planejar os lances e arrumar armadilhas.

## Modos

| Modo | Jogadores | Como é |
|---|---|---|
| **Xeque-Bomba** | 2, ou 1 contra bot | Xadrez com minas escondidas |
| **Xadrez clássico** | 2, ou 1 contra bot | Xadrez tradicional |
| **Campo minado cooperativo** | 2 a 4 | Todos abrem o mesmo campo, em turnos, até limpar as casas seguras |

## Novidades da versão 3.5

- **Conjunto Low Poly 3D:** tabuleiro em perspectiva com peças em 3D (usados sempre juntos).
- **Jogo bem mais fluido:** arrastar peças ficou muito mais leve.
- **Jogar contra bot**, com dificuldade de 100 a 3000 (são níveis, não Elo medido; não vale Elo nem conquista).
- **Partidas salvas:** salve no fim e reveja lance por lance no perfil.
- **Pré-lances** e, no xadrez clássico, **setas** e marcação de casas.
- **Efeitos sonoros** e nova animação de explosão.
- Novos tabuleiros e conjuntos de peças: Duelo, Kids, Reykjavík 72, Mármore & Ouro, wollyXD (gatos) e Rubi.
- Código de sala no campo cooperativo.

Também tem: perfil com nome próprio, Elo por modalidade, conquistas, estatísticas e selo **GM** com conjunto exclusivo para quem chegar a 2500 de Elo.

## Baixar e executar

Baixe o arquivo **Xeque-Bomba-para-amigos.zip** e extraia **tudo** (não abra o jogo de dentro do ZIP).

### Windows 10/11 (64 bits)

Dê dois cliques em `Windows\Xeque-Bomb.exe` (ou em `Windows\iniciar.bat`).

O programa não tem assinatura digital. Se o SmartScreen aparecer, clique em **Mais informações → Executar assim mesmo**.

### Linux (64 bits)

```sh
cd Xeque-Bomb/Linux
chmod +x iniciar.sh Xeque-Bomb
bash iniciar.sh
```

Precisa de sessão gráfica X11 ou Wayland com XWayland. Para ter som: `pw-play`, `paplay` ou `aplay` (pacote `alsa-utils`).

## Jogar com um amigo

Os dois precisam usar a **mesma versão**.

1. Fiquem na mesma rede local, ou criem uma rede virtual:
   - **[Radmin VPN](https://www.radmin-vpn.com/)** (só Windows): um cria a rede e o outro entra com o nome e a senha.
   - **[ZeroTier](https://www.zerotier.com/download/)** (Windows e Linux): criem uma rede em my.zerotier.com, entrem nela e autorizem os aparelhos.
2. Quem vai hospedar: **Criar sala**, escolha as opções e clique em **Copiar convite**.
3. O outro: **Entrar em sala → Colar convite → Conectar**.
4. O anfitrião clica em **Iniciar partida**.

### Firewall

Só o anfitrião precisa liberar a porta **47615/TCP**. No Windows, clique em **Permitir acesso** e marque redes privadas e públicas. No Linux com ufw: `sudo ufw allow 47615/tcp`.

### Contas e Elo (opcional)

Para nomes únicos e Elo oficial, **um** jogador ativa em Configurações **Ligar neste PC: sim** (porta **47617/TCP**) e mantém o jogo aberto. Os outros digitam o IP dele e clicam em **Conectar ao servidor**. Sem isso, o perfil e o Elo ficam só no seu computador.

## Controles

| Ação | Como |
|---|---|
| Mover peça | Clicar ou arrastar |
| Bandeira (Xeque-Bomba e cooperativo) | Botão direito |
| Seta ou destaque (clássico) | Arrastar ou clicar com o botão direito |
| Inverter o tabuleiro | **F** |
| Cancelar pré-lances e setas | **Esc** |

## Regras das minas

- As minas começam em casas vazias, nas fileiras 3 a 6.
- Casa segura mostra quantas minas existem ao redor.
- Peça que pisa em uma mina é destruída, e a casa fica segura depois.
- **O rei nunca explode:** ele desarma a mina.
- Se a explosão deixaria seu próprio rei em xeque, a jogada é recusada.
- Os destaques de lances não revelam onde estão as minas.

## Segurança

O computador do anfitrião comanda a partida e não envia ao convidado a posição das minas escondidas. A conexão do jogo não é criptografada por si só, então jogue com pessoas de confiança.
