#!/usr/bin/env bash
# Installe StreamCouch sur un nouvel appareil (SteamOS en mode Bureau, Arch, toute distribution)
# et l'ajoute à Steam. Servi avec les mises à jour : https://risenr0ck.github.io/streamcouch-updates/install.sh
#   bash <(curl -sL https://risenr0ck.github.io/streamcouch-updates/install.sh)
# Ensuite, l'appli se met à jour seule (Paramètres › Mises à jour).
set -euo pipefail
APP=io.github.streamcouch.StreamCouch
URL="https://risenr0ck.github.io/streamcouch-updates/"

echo "== Installation de StreamCouch (dans ton dossier personnel, conservé par les mises à jour de SteamOS)"
flatpak install --user --noninteractive --or-update "${URL}streamcouch.flatpakref"

echo "== Ajout à Steam"
if pgrep -x steam >/dev/null; then
    echo "Steam est ouvert : quitte-le (Steam › Quitter), puis lance :"
    echo "  flatpak run --filesystem=~/.local/share/Steam --filesystem=~/.steam --command=streamcouch-add-to-steam $APP"
    exit 0
fi
flatpak run --filesystem=~/.local/share/Steam --filesystem=~/.steam --command=streamcouch-add-to-steam "$APP"
echo "== Terminé. Relance Steam : StreamCouch est dans ta bibliothèque."
echo "   Dans l'appli : Paramètres › Se connecter à Twitch, puis Synchronisation entre appareils › Synchroniser avec GitHub."
