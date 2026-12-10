#!/bin/bash

# Installation script for Dotfiles-42
# - Fedora + GNOME : installe localement kitty et pdfterm
# - Deploie .config/* dans ~/.config/ avec confirmation avant ecrasement
#   (aucune confirmation si le fichier est ajoute ou identique)

set -e

CONFIG_DIR=".config"
DEST_DIR="$HOME/.config"

# Couleurs
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "🔧 Installation des dotfiles..."

# --- Detection de l'environnement ---
OS_ID=""
if [ -f /etc/os-release ]; then
    # shellcheck disable=SC1091
    . /etc/os-release
    OS_ID="$ID"
fi
DESKTOP="${XDG_CURRENT_DESKTOP:-}"

# --- Installation Fedora / GNOME : kitty + pdfterm ---
if [ "$OS_ID" = "fedora" ]; then
    echo "📌 Systeme Fedora detecte"
    if echo "$DESKTOP" | grep -qi "gnome"; then
        echo "🖥️  Bureau GNOME detecte"
        echo "📦 Installation locale de kitty et pdfterm..."

        # kitty via dnf (terminal requis par pdfterm / protocole graphique kitty)
        if ! command -v kitty &>/dev/null; then
            echo "➡️  Installation de kitty (dnf)..."
            sudo dnf install -y kitty
        else
            echo "✅ kitty deja installe"
        fi

        # pdfterm via cargo depuis git (Rust)
        # https://github.com/jrf/pdfterm
        if ! command -v pdfterm &>/dev/null; then
            echo "➡️  Installation de pdfterm (cargo depuis https://github.com/jrf/pdfterm.git)..."
            if ! command -v cargo &>/dev/null; then
                echo "❌ cargo (Rust) est requis pour installer pdfterm. Installez-le puis relancez."
                exit 1
            fi
            cargo install --locked --git https://github.com/jrf/pdfterm.git
        else
            echo "✅ pdfterm deja installe"
        fi
    else
        echo "ℹ️  Bureau non-GNOME (« $DESKTOP »), installation kitty/pdfterm ignoree."
    fi
else
    echo "ℹ️  Systeme non-Fedora (« $OS_ID »), installation kitty/pdfterm ignoree."
fi

# --- Deploiement des dotfiles ---
mkdir -p "$DEST_DIR"

shopt -s nullglob
for item in "$CONFIG_DIR"/*; do
    [ -e "$item" ] || continue
    name="$(basename "$item")"
    dest="$DEST_DIR/$name"

    if [ -e "$dest" ]; then
        # L'element existe deja a destination
        if diff -rq "$item" "$dest" >/dev/null 2>&1; then
            # Identique : rien a ajouter, pas de confirmation
            echo "⏩ $name : identique, inchangé"
        else
            # Differ : demander confirmation avant ecrasement uniquement
            echo ""
            echo "⚠️  $name : une configuration existe deja et differe de celle du depot."
            if [ -t 0 ]; then
                read -rp "Voulez-vous l'ecraser par la version du depot ? [o/N] " reponse
            else
                reponse="n"
            fi
            if [[ "$reponse" =~ ^[oO]$ ]]; then
                rm -rf "$dest"
                cp -r "$item" "$dest"
                echo "✅ $name : remplace par la version du depot"
            else
                echo "⏭️  $name : conserve (version existante)"
            fi
        fi
    else
        # Nouvel element : ajout simple, pas de confirmation
        cp -r "$item" "$dest"
        echo "✅ $name : ajoute"
    fi
done
shopt -u nullglob

echo ""
echo "✅ Installation terminee ! Redemarrez votre shell ou ouvrez un nouveau terminal."