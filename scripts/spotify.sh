#!/bin/bash

# Verifica se o Spotify está em execução
if ! playerctl --player=spotify status &>/dev/null; then
  echo "󰓇 404 - not found"
  exit 0
fi

# Tenta pegar informações da faixa atual
status=$(playerctl --player=spotify status 2>/dev/null)
title=$(playerctl --player=spotify metadata title 2>/dev/null)
artist=$(playerctl --player=spotify metadata artist 2>/dev/null)

# Se não tiver música tocando
if [ "$status" != "Playing" ]; then
  echo "  $title - $artist"
else
  echo "󰝚  $title - $artist"
fi
