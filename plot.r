library(tidyverse)

# words <- read.csv("word_frequencies.csv")
# 
# words |>
#   filter(count >= 3) |>                       # the 20 most frequent words
#   ggplot(aes(x = count, y = reorder(word, count))) +
#   geom_col(fill = "steelblue") +
#   labs(x = "Times used", y = NULL, title = "Most frequent words") +
#   theme_classic()

# install.packages("ggwordcloud")   # once
library(tidyverse)
library(ggwordcloud)
library(gtable)

words <- read.csv("word_frequencies.csv") |>
  filter(!grepl("^[0-9]+$", word))      # drop number-only entries like "1947"

words <- words |>
  mutate(tier = cut(
    count,
    breaks = c(0, 1, 3, 9, Inf),
    labels = c("1", "2-3", "4-9", "10+")
  ))

set.seed(42)

cloud_plot <- ggplot(words, aes(label = word, size = count, color = tier)) +
  geom_text_wordcloud() +
  scale_size_area(max_size = 8) +
  scale_color_manual(
    name = "Times used",
    values = c(
      "1"    = "grey70",
      "2-3"  = "#138808",   # India green
      "4-9"  = "#FF9933",   # saffron
      "10+"  = "#000080"    # navy (Chakra blue)
    )
  ) +
  theme_minimal()

ggsave("cloud_new.png", plot = cloud_plot , width = 8, height = 5, dpi = 150)
