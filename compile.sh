pdfs=""

for filename in *.nde; do
    echo "Creating PDF for $filename"
    "/mnt/c/Program Files (x86)/nanDECK/nanDECK.exe" $filename /createpdf
    pdfs="${pdfs} ${filename%.nde}.pdf"
done

pdfunite $pdfs compiled.pdf
