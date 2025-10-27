#!/bin/bash

chosen=$(echo -e "Desligar\nReiniciar\nSuspender" | rofi -dmenu -p "Power")

case "$chosen" in
  "Desligar") systemctl poweroff ;;
  "Reiniciar") systemctl reboot ;;
  "Suspender") systemctl suspend ;;
esac
