#!/bin/sh
# Installs Duetto with everything it needs on macOS and Linux (WSL2 too), then signs in to the selected agents:
#   curl -fsSL https://raw.githubusercontent.com/ambartsumov/duetto/main/install.sh | sh
# What is already there stays as it is. Running it again updates Duetto.
# DUETTO_WHEEL=<file or URL> installs that build instead of the latest release.
set -eu

REPO=https://github.com/ambartsumov/duetto

case "${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}" in ru*) ru=1 ;; *) ru= ;; esac
say() { if [ -n "$ru" ]; then printf '%s\n' "$2"; else printf '%s\n' "$1"; fi; }
die() { say "Error: $1" "Ошибка: $2" >&2; exit 1; }
has() { command -v "$1" >/dev/null 2>&1; }
tty_ok() { ( : </dev/tty ) 2>/dev/null; }

# Downloads into a file. A connection that breaks is made again and goes on from there.
get() { # url file
  rm -f "$2"
  for try in 1 2 3 4 5 6 7 8; do curl -fsSL -C - "$1" -o "$2" && return; sleep 2; done
  return 1
}

# Runs a downloaded installer; a broken download is never run.
run_script() { # url shell
  script=$(mktemp)
  get "$1" "$script" || die "could not download $1" "не удалось скачать $1"
  for try in 1 2 3; do  # these installers give up when the connection drops once
    if tty_ok; then "$2" "$script" </dev/tty; else "$2" "$script" </dev/null; fi && { rm -f "$script"; return; }
    [ "$try" = 3 ] || sleep 3
  done
  die "$1 failed" "сбой в $1"
}

as_root() {
  if [ "$(id -u)" = 0 ]; then "$@"
  elif has sudo; then sudo "$@"
  else die "run as root: $*" "выполните от имени root: $*"; fi
}

packages() {
  if [ "$os" = Darwin ]; then
    if ! has brew; then
      tty_ok || die "install Homebrew first: https://brew.sh" "сначала установите Homebrew: https://brew.sh"
      say "Installing Homebrew: it asks for your Mac password." "Ставлю Homebrew: он спросит пароль от Mac."
      run_script https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh /bin/bash
      brew=/opt/homebrew/bin/brew; [ -x "$brew" ] || brew=/usr/local/bin/brew
      line="eval \"\$($brew shellenv)\""
      grep -qsF "$line" "$HOME/.zprofile" || printf '\n%s\n' "$line" >>"$HOME/.zprofile"
      eval "$("$brew" shellenv)"
    fi
    brew install "$@"
  elif has apt-get; then as_root apt-get update -qq && as_root apt-get install -y "$@"
  elif has dnf; then as_root dnf install -y "$@"
  elif has pacman; then as_root pacman -S --needed --noconfirm "$@"
  elif has zypper; then as_root zypper --non-interactive install "$@"
  else die "install these packages and run again: $*" "установите эти пакеты и запустите снова: $*"; fi
}

sign_in() { # name, check, login
  if $2 >/dev/null 2>&1; then
    say "✓ $1: already signed in" "✓ $1: вход уже выполнен"
  elif tty_ok; then
    say "Sign in to $1: the browser opens, or open the link below." "Вход в $1: откроется браузер, или откройте ссылку ниже."
    $3 </dev/tty || true
    $2 >/dev/null 2>&1 || todo="$todo
  $3"
  else
    todo="$todo
  $3"
  fi
}

main() {
  os=$(uname -s); arch=$(uname -m); todo=
  [ -z "${SUDO_USER:-}" ] || die "run it without sudo" "запустите без sudo"
  has curl || die "install curl first" "сначала установите curl"
  # A shell under Rosetta calls an Apple silicon Mac x86_64.
  if [ "$os" = Darwin ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ]; then arch=arm64; fi
  case "$os-$arch" in
    Linux-*) [ -z "$(ls /lib/ld-musl-* 2>/dev/null)" ] || [ -n "$(ls /lib*/ld-linux* 2>/dev/null)" ] ||
      die "Alpine Linux is not supported" "Alpine Linux не поддерживается" ;;
  esac
  case "$os-$arch" in
    Linux-x86_64) tag=manylinux_2_17_x86_64.musllinux_1_1_x86_64 ;;
    Linux-aarch64 | Linux-arm64) tag=manylinux_2_17_aarch64.musllinux_1_1_aarch64 ;;
    Darwin-arm64) tag=macosx_11_0_arm64 ;;
    Darwin-x86_64) tag=macosx_11_0_x86_64 ;;
    *) die "$os $arch is not supported" "$os $arch не поддерживается" ;;
  esac
  old_path=$PATH
  PATH="$HOME/.local/bin:$PATH:/opt/homebrew/bin:/usr/local/bin"; export PATH

  say "1/4 tmux and git" "1/4 tmux и git"
  need=
  has tmux || need=tmux
  # On a Mac without developer tools /usr/bin/git only opens a dialog.
  if ! has git || { [ "$os" = Darwin ] && [ "$(command -v git)" = /usr/bin/git ] && ! xcode-select -p >/dev/null 2>&1; }; then
    need="$need git"
  fi
  # shellcheck disable=SC2086  # a list of words
  [ -z "$need" ] || packages $need
  v=$(tmux -V | sed 's/[^0-9.]*\([0-9]*\)\.\([0-9]*\).*/\1 \2/')
  # shellcheck disable=SC2086
  set -- $v
  [ "$1" -gt 3 ] || { [ "$1" = 3 ] && [ "$2" -ge 3 ]; } ||
    die "tmux 3.3 or newer is needed, this system has $1.$2 (Ubuntu has it since 24.04, Debian since 12)" \
        "нужен tmux 3.3 или новее, в этой системе $1.$2 (в Ubuntu он есть с 24.04, в Debian с 12)"

  say "2/4 Agents" "2/4 Агенты"
  choice=3
  if tty_ok; then
    say "One agent is enough. OpenCode offers free models without an account." \
        "Достаточно одного агента. В OpenCode есть бесплатные модели без регистрации."
    say "Which agents should Duetto install?" "Каких агентов установить?"
    say "1) Claude Code   2) Codex   3) Both   4) Other / already installed   5) OpenCode" \
        "1) Claude Code   2) Codex   3) Оба   4) Другой / уже установлены   5) OpenCode"
    while :; do
      printf '1–5 [3]: '
      read -r choice </dev/tty || die "cancelled" "отменено"
      choice=${choice:-3}
      case "$choice" in 1|2|3|4|5) break ;; esac
    done
  fi
  if [ "$choice" = 1 ] || [ "$choice" = 3 ]; then
    has claude || run_script https://claude.ai/install.sh bash
  fi
  if { [ "$choice" = 2 ] || [ "$choice" = 3 ]; } && ! has codex; then
    CODEX_NON_INTERACTIVE=1; export CODEX_NON_INTERACTIVE
    run_script https://chatgpt.com/codex/install.sh sh
  fi

  if [ "$choice" = 5 ]; then
    PATH="$PATH:$HOME/.opencode/bin"
    has opencode || run_script https://opencode.ai/install bash
  fi

  say "3/4 Duetto" "3/4 Duetto"
  has uv || run_script https://astral.sh/uv/install.sh sh
  wheel=${DUETTO_WHEEL:-}
  if [ -z "$wheel" ]; then
    for try in 1 2 3 4 5 6; do
      latest=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$REPO/releases/latest") && break
      latest=; sleep 2
    done
    [ -n "$latest" ] || die "GitHub does not answer" "GitHub не отвечает"
    latest=${latest##*/}
    base="$REPO/releases/download/$latest" name="duetto-${latest#v}-py3-none-$tag.whl"
    folder="${XDG_DATA_HOME:-$HOME/.local/share}/duetto/releases"  # the self-update keeps its wheels here too
    wheel="$folder/$name"
    mkdir -p "$folder"
    get "$base/SHA256SUMS" "$wheel.sum" && get "$base/$name" "$wheel.part" ||
      die "could not download $name" "не удалось скачать $name"
    if has sha256sum; then sum=$(sha256sum "$wheel.part"); else sum=$(shasum -a 256 "$wheel.part"); fi
    grep -qxF "${sum%% *}  $name" "$wheel.sum" ||
      die "$name is damaged, run the installer again" "файл $name повреждён, запустите установку ещё раз"
    mv "$wheel.part" "$wheel"; rm -f "$wheel.sum"
  fi
  uv tool install --quiet --force --python 3.13 "$wheel" || die "could not install $wheel" "не удалось установить $wheel"
  uv tool update-shell --quiet || true

  say "4/4 Sign-in and checks" "4/4 Вход и проверка"
  if [ "$choice" = 1 ] || [ "$choice" = 3 ]; then
    sign_in Claude "claude auth status" "claude auth login"
  fi
  if [ "$choice" = 2 ] || [ "$choice" = 3 ]; then
    if [ -n "${SSH_CONNECTION:-}" ]; then codex_login="codex login --device-auth"; else codex_login="codex login"; fi
    sign_in Codex "codex login status" "$codex_login"
  fi

  echo
  if ! team doctor; then
    if [ "$choice" = 4 ]; then
      say "If no agent was found, install one, for example: team agents add gemini --install" \
          "Если агент не найден, установите его, например: team agents add gemini --install"
    fi
    exit 1
  fi
  echo
  [ -z "$todo" ] || say "Still to do, sign in:$todo" "Осталось войти:$todo"
  case ":$old_path:" in
    *":$HOME/.local/bin:"*) ;;
    *) say "Open a new terminal window first, so that it finds the new commands." \
           "Сначала откройте новое окно терминала, чтобы он нашёл новые команды." ;;
  esac
  say "Ready. Start it in your project's folder: cd my-project && team" \
      "Готово. Запуск в папке проекта: cd мой-проект && team"
}

main "$@"
