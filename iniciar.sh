#!/bin/sh
# Inicia o Xeque-Bomb verificando o necessário.
cd "$(dirname "$0")" || exit 1
erro() {
	echo "Xeque-Bomb: $1" >&2
	command -v zenity >/dev/null 2>&1 && zenity --error --text="$1" 2>/dev/null
	exit 1
}
[ "$(uname -m)" = "x86_64" ] || erro "Este pacote é para PCs 64 bits (x86_64). Recompile com build/build.sh."
[ -f ./Xeque-Bomb ] || erro "Arquivo Xeque-Bomb não encontrado. Extraia o ZIP inteiro."
[ -x ./Xeque-Bomb ] || chmod +x ./Xeque-Bomb 2>/dev/null || erro "Sem permissão. Rode: chmod +x Xeque-Bomb"
[ -n "$DISPLAY" ] || erro "Nenhuma sessão gráfica (DISPLAY). Abra pelo ambiente gráfico; no Wayland, ative o XWayland."
command -v pw-play >/dev/null 2>&1 || command -v paplay >/dev/null 2>&1 || command -v aplay >/dev/null 2>&1 ||
	echo "Aviso: sem pw-play/paplay/aplay, o jogo ficará sem som (instale alsa-utils)." >&2
exec ./Xeque-Bomb "$@"
