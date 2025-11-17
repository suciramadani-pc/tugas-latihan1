#!/bin/bash
echo "=== Laporan file sistem ===" > report.txt
echo "jumlah file per folder:" >> report.txt
ls -R | wc -l >> report.txt
echo "total baris ukuran setiap folder: " >> report.txt
du -sh * >> report.txt
echo "" >> report.txt
echo "total baris dalam semua file teks: " >> report.txt
find documents -type f -name "*.txt" | xargs wc -l >> report.txt

