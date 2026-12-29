# ♟️ Xeque-Bomb 0.2.0

**Xadrez com uma reviravolta explosiva.**

Xeque-Bomb combina o xadrez tradicional com mecânicas de minas escondidas, estratégia e multiplayer entre computadores. Jogue partidas clássicas, desafie amigos ou explore modos completamente diferentes.

Disponível para **Windows e Linux (64 bits)**.

---

## ✨ Novidades da versão 0.2.0

- Interface renovada com identidade visual roxa.
- Sistema de perfis com nomes permanentes.
- Estatísticas, conquistas e histórico de partidas.
- Sistema de Elo e selo GM.
- Emojis dentro do jogo.
- Busca automática de salas.
- Convites para partidas multiplayer.
- Personalização com 8 tabuleiros e 8 conjuntos de peças.
- 4 opções de tamanho para o tabuleiro e peças.
- Conjuntos especiais, incluindo Duelo, Kids, Reykjavík 72 e Mármore & Ouro.

### 🎮 Modos de jogo

**Xadrez clássico**
- Experiência tradicional de xadrez.
- Regras clássicas e partidas competitivas.

**Xeque-Bomb**
- Xadrez com minas escondidas.
- Cada movimento pode esconder uma surpresa.
- Estratégia, dedução e cuidado são essenciais.

**Campo minado cooperativo**
- De 2 a 4 jogadores.
- Trabalho em equipe para revelar todas as casas seguras.
- Turnos de até 5 minutos.
- Suporte para até 1000 bombas.

---

## 💻 Downloads

Acesse a seção de Releases para baixar a versão mais recente.

- **Windows:** Xeque-Bomb.exe
- **Linux:** Xeque-Bomb

[Baixar Xeque-Bomb](../../releases/latest)

---

## 📥 Como instalar

### Windows 10/11 (64 bits)

1. Baixe o arquivo ZIP.
2. Extraia todo o conteúdo.
3. Entre na pasta `Windows`.
4. Abra `iniciar.bat` ou `Xeque-Bomb.exe`.

**Aviso:** como o executável não possui assinatura digital, o Windows SmartScreen pode exibir um aviso de segurança.

### Linux (64 bits)

Compatível com distribuições como Ubuntu, Linux Mint, Debian e Fedora.

1. Baixe e extraia o ZIP.
2. Abra a pasta `Linux`.
3. Abra o terminal nessa pasta.
4. Execute:

```bash
chmod +x Xeque-Bomb iniciar.sh
./iniciar.sh
```

É necessário um ambiente gráfico com X11 ou Wayland com XWayland.

---

## 🌐 Multiplayer

Jogue com amigos através de uma conexão entre computadores.

O Xeque-Bomb oferece suporte a:
- Radmin VPN (Windows).
- ZeroTier (Windows e Linux).
- Rede local (LAN).

**Importante:** os jogadores precisam utilizar a mesma versão do jogo.

### Como jogar com amigos

**1. Conectem-se à mesma rede**

Escolham uma solução de rede virtual ou utilizem uma rede local.

**2. Criem uma sala**

No menu, selecione `Criar sala`, escolha o modo de jogo e configure as opções.

**3. Compartilhem o convite**

Utilizem a opção `Copiar convite` para compartilhar os dados da sala.

**4. Entrem na partida**

O outro jogador deve selecionar `Entrar em sala`, inserir o convite e conectar-se.

**5. Iniciem o jogo**

Quando todos estiverem conectados, o anfitrião poderá iniciar a partida.

### Portas de conexão

| Porta | Protocolo | Finalidade |
|---|---|---|
| 47615 | TCP | Partidas multiplayer |
| 47616 | UDP | Busca automática de salas |
| 47617 | TCP | Servidor de contas e Elo |

Normalmente, é necessário liberar as portas correspondentes no firewall do computador anfitrião.

Com uma VPN, não é necessário configurar redirecionamento de portas no roteador.

### Servidor de contas e Elo

O jogo permite utilizar um computador como servidor de contas.

Com esse recurso:
- Os nomes dos jogadores são compartilhados.
- O Elo é centralizado.
- O histórico oficial é sincronizado.
- O selo GM é associado ao perfil oficial.

Para utilizar esse recurso, um computador deve manter o jogo aberto e ativar a opção `Ligar neste PC` nas configurações.

Os demais jogadores devem inserir o IP virtual desse computador e selecionar `Conectar ao servidor`.

Sem o servidor, os perfis e resultados permanecem locais e provisórios.

---

## 💣 Regras do Xeque-Bomb

- As minas aparecem em casas vazias no início da partida.
- Uma casa segura revela a quantidade de minas vizinhas.
- Casas com zero minas vizinhas são reveladas automaticamente.
- Uma peça que entra em uma mina é destruída.
- O rei não pode ser destruído: ele desarma a mina.
- Uma jogada que deixaria o próprio rei em xeque é recusada.
- Os destaques de movimentos não revelam a localização das minas.
- As regras tradicionais de empate do xadrez também são aplicadas.

### Controles

| Ação | Controle |
|---|---|
| Mover peças | Clique ou arraste |
| Bandeira | Botão direito |
| Inverter tabuleiro | F |
| Cancelar ação | Esc |

---

## 🔄 Atualizações

Para atualizar o jogo:

1. Baixe a versão mais recente na página de Releases.
2. Extraia o novo arquivo ZIP.
3. Substitua a pasta antiga pelos novos arquivos.

Seus perfis e preferências são armazenados separadamente da pasta do jogo.

**Atenção:** faça cópias de segurança dos seus dados antes de atualizações importantes.

---

## 🔒 Segurança e conexão

O computador anfitrião controla as partidas multiplayer e valida os movimentos.

A conexão do jogo não possui criptografia própria. Ao utilizar Radmin VPN ou ZeroTier, o tráfego passa pela proteção da rede virtual correspondente.

O computador utilizado como servidor de contas também deve ser protegido e mantido sob controle de alguém confiável.

---

## 📌 Próximos recursos

Alguns recursos ainda não estão disponíveis:

- Sistema de amigos.
- Desafios entre jogadores.

Novidades e melhorias poderão ser adicionadas nas próximas versões.

---

**Xeque-Bomb — o xadrez nunca foi tão imprevisível.**
