#!/bin/bash

case "$1" in
  --date|-d)
    date
    ;;
  --logs|-l)
    count=${2:-100}
    for i in $(seq 1 $count); do
      filename="log${i}.txt"
      echo "$filename" > "$filename"
      echo "skrypt.sh" >> "$filename"
      echo "$(date)" >> "$filename"
    done
    echo "Utworzono $count plików logów."
    ;;
  --help|-h)
    echo "Dostępne opcje:"
    echo "  --date,  -d        Wyświetla dzisiejszą datę"
    echo "  --logs,  -l [n]    Tworzy n plików logów (domyślnie 100)"
    echo "  --help,  -h        Wyświetla dostępne opcje"
    ;;
  *)
    echo "Nieznana opcja. Użyj --help aby zobaczyć dostępne opcje."
    ;;
esac