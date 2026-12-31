library(pdftools)

pages <- pdf_text("1154_trystnehru.pdf")
cat(pages, sep = "\n")   # check what was extracted

writeLines(pages, "trystnehru.txt", useBytes = TRUE)

