#!/bin/bash

# Usando ícones de texto (Nerd Fonts)
chosen=$(echo -e "  Desligar\n  Reiniciar\n  Suspender" | rofi -dmenu -p "Power")

case "$chosen" in
  "  Desligar") systemctl poweroff ;;
  "  Reiniciar") systemctl reboot ;;
  "  Suspender") systemctl suspend ;;
esac