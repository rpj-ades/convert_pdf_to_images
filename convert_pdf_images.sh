# #!/bin/bash

INPUT_DIR="pdfs"
OUTPUT_DIR="images"
# Resolusi (semakin tinggi semakin tajam gambarnya)
DPI=300

mkdir -p "$OUTPUT_DIR"

for pdf in "$INPUT_DIR"/*.pdf; do
  filename=$(basename "$pdf" .pdf)
  echo "--------------------------------------------------"
  echo "⏳ Mulai mengonversi: $filename.pdf"

  start_time=$(date +%s)

  magick -density $DPI "$pdf" -quality 100 "$OUTPUT_DIR/${filename}_page_%03d.png"

  end_time=$(date +%s)
  duration=$((end_time - start_time))

  echo "✅ Selesai: $filename.pdf dalam $duration detik"
done

echo "--------------------------------------------------"
echo "🎉 Semua file berhasil dikonversi!"