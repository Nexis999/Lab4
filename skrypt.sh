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
    echo "  --init,  -i        Klonuje repozytorium i dodaje do PATH"
    echo "  --error, -e [n]    Tworzy n folderów error z plikami (domyślnie 100)"
    ;;
  --init|-i)
    repo_url=$(git config --get remote.origin.url)
    git clone "$repo_url" .
    export PATH="$PATH:$(pwd)"
    echo "Repozytorium sklonowane, ścieżka dodana do PATH."
    ;;
  --error|-e)
    count=${2:-100}
    for i in $(seq 1 $count); do
      mkdir -p "error${i}"
      echo "error${i}.txt" > "error${i}/error${i}.txt"
    done
    echo "Utworzono $count plików error."
    ;;
  *)
    echo "Nieznana opcja. Użyj --help aby zobaczyć dostępne opcje."
    ;;
esac