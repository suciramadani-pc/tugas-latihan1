#!/bin/bash

echo "cari file berdasarkan : "
echo "1. Nama"
echo "2. Ukuran"
echo "3. Konten"
read -p "Pilih (1/2/3): " opt

#Default direktori pencarian (seluruh sistem atau home)
dir="${1:-/home/suci/bunga}"

case $opt in
1)
read -p "Masukkan nama file: " name
echo "hasil pencarian:"
find "$dir" -type f -iname "$name"
;;
2)
read -p "Masukkan ukuran minimum (contoh: 1K, 1M); " size
echo "hasil pencarian:"
find "$dir" -type f -size "$size"
;;
3)
read -p "Masukkan kata yang dicari dalam isi file: " keywoard
echo "hasil pencarian:"
grep -Ril "$keyword" "$dir"
;;
*)
echo "pilihan tidak valid."
;;
esac
