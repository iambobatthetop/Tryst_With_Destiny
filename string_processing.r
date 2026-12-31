library(stringr)
library(stringi)

# # 1. read and clean
lines <- stri_read_lines("trystnehru.txt", encoding = "UTF-8")
raw <- str_c(lines, collapse = "\n")
joined <- str_replace_all(text, "-\\n\\s*", "")   # rejoin words split across lines
text <- str_squish(stri_trans_nfc(joined))        # tidy characters and spaces

cat(str_sub(raw,1,500))
cat(str_sub(text, 1, 500))


# 3. most frequent words, without "the", "of" etc.
content <- words[!words %in% tidytext::stop_words$word]
freq <- sort(table(content), decreasing = TRUE)
head(freq, 15)                      # display the top 15

# # save all the counts
freq_df <- as.data.frame(freq)
names(freq_df) <- c("word", "count")
write.csv(freq_df, "word_frequencies.csv", row.names = FALSE, fileEncoding = "UTF-8")