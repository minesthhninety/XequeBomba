# Xeque-Bomba 💣♟️

Xadrez com campo minado, para **Windows** e **Linux**. Sem instalação.

- [Como baixar](#como-baixar)
- [Novidades](#novidades)

## Como baixar

Nesta página do GitHub, clique no botão verde **Code → Download ZIP** e extraia **tudo** (não abra o jogo de dentro do ZIP).

### Windows 10/11 (64 bits)

1. Abra a pasta extraída e entre em `Windows`.
2. Dê dois cliques em `Xeque-Bomb.exe`.

O jogo não tem assinatura digital. Se o SmartScreen aparecer, clique em **Mais informações → Executar assim mesmo**. Se for hospedar uma partida e o firewall perguntar, clique em **Permitir acesso**.

### Linux (64 bits)

Abra um terminal dentro da pasta extraída e rode:

```sh
cd Linux
chmod +x iniciar.sh Xeque-Bomb
./iniciar.sh
```

Precisa de ambiente gráfico (X11, ou Wayland com XWayland). Para ter som: `pw-play`, `paplay` ou `aplay` (pacote `alsa-utils`).

## Novidades

Para jogar com um amigo, os dois precisam da **mesma versão**. As regras estão no menu **Como jogar**, dentro do jogo.

### 3.8

- Três bots exclusivos no xadrez clássico, cada um só na sua modalidade:
  - **Classical:** Magnus Carlsen (posicional e forte em finais)
  - **Blitz:** Hikaru Nakamura (agressivo e imprevisível)
  - **Rapid:** Pedro Cardoso (nível intermediário, gosta de ganhar material)
- Escolha na criação da sala: jogar contra outra pessoa, contra um bot por Elo ou contra o bot da modalidade.
- Os bots são personagens do jogo, sem ligação oficial com os jogadores citados.

### 3.7

- Modalidades do xadrez clássico:
  - **Bullet:** 1+0, 1+1, 2+0, 2+1
  - **Blitz:** 3+0, 3+2, 5+0, 5+3
  - **Rapid:** 10+0, 10+5, 15+10, 25+0
  - **Classical:** 30+0, 60+0, 90+30, 120+0
  - **Correspondência:** 1, 3 ou 7 dias por lance, com a partida salva para continuar depois
- **Tempo personalizado**, com relógios diferentes para brancas e pretas (essas partidas não valem Elo).
- Novas avaliações de jogada: **Excelente**, **Incerta** e **Erro grave**.
- Contagem das avaliações no fim da partida, no replay e no perfil.
- **50 conquistas**, com homenagens a Nakamura, Carlsen e Fischer.

### 3.6

- **Avaliar Jogadas:** cada lance recebe uma nota (sem relógio).
- Novas conquistas, com raridades e algumas secretas.

### 3.4

- Tabuleiro e peças **Low Poly 3D**.

### 3.3

- Jogo bem mais fluido, principalmente ao arrastar peças.

### Versões anteriores

- Três modos: **Xeque-Bomba**, **xadrez clássico** e **campo minado cooperativo** (2 a 4 jogadores).
- Partidas em rede local, Radmin VPN ou ZeroTier.
- Modo contra **bot**.
- Perfil, Elo, estatísticas e conquistas.
- Partidas salvas para rever lance por lance.
- Pré-lances, setas e efeitos sonoros.
- Vários tabuleiros e conjuntos de peças.
