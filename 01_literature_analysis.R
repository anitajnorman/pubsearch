##==========================================================
# Project: pubsearch
# Script: 05_revision_mtDNA.R
#
# Purpose:
#   Reanalyse the OpenAlex literature search used in the
#   submitted manuscript, incorporating mitochondrial DNA
#   search terms requested during peer review.
#
# Input:
#   OpenAlex CSV export retrieved 19 January 2026
#
# Last Updated: 2026-09-16 by Anita Norman
##==========================================================

library(dplyr)
library(stringr)
library(readr)
library(ggplot2)


# 1. Import OpenAlex records

oa_data <- read_csv(
  "data/raw/works-csv-ReaVho6X6JmxEugsRrk5Pb.csv"
)


# 2. Create searchable title and abstract field

# Replace missing titles/abstracts with empty strings and combine
# them into a single field for keyword searching.
oa_data <- oa_data %>%
  mutate(
    search_text = paste(
      coalesce(display_name, ""),
      coalesce(abstract, "")
    )
  )


# 3. Define search terms

# Original genetics search terms listed in Box 1 of the
# submitted manuscript.
genetics_terms <- c(
  "amplicon sequencing",
  "ddRAD",
  "ddRADseq",
  "eDNA",
  "environmental DNA",
  "GBS",
  "gene flow",
  "genetics",
  "genome",
  "genome-wide",
  "genomics",
  "genotyping-by-sequencing",
  "genotyping-by-the-thousands",
  "gt1000",
  "heterozygosity",
  "homozygosity",
  "metabarcoding",
  "metagenomics",
  "microsatellite",
  "microsatellites",
  "next generation sequencing",
  "NGS",
  "RAD",
  "RADseq",
  "reduced representation sequencing",
  "RFLP",
  "short tandem repeats",
  "single nucleotide polymorphism",
  "single nucleotide polymorphisms",
  "SNP",
  "SNPs",
  "STRs",
  "WGS",
  "mtDNA",
  "mitochondrial DNA",
  "mitochondrial haplotype",
  "cytochrome b",
  "D-loop",
  "control region"
)


# Build search pattern
genetics_pattern <- paste0(
  "\\b(",
  paste(genetics_terms, collapse = "|"),
  ")\\b"
)

# Identify genetics publications
oa_data <- oa_data %>%
  mutate(
    genetics = str_detect(
      search_text,
      regex(genetics_pattern, ignore_case = TRUE)
    )
  )

# Calculate annual proportions
by_year <- oa_data %>%
  filter(publication_year >= 1980,
         publication_year <= 2025) %>%
  group_by(publication_year) %>%
  summarise(
    total_publications = n(),
    genetics_publications = sum(genetics, na.rm = TRUE),
    proportion_genetics = genetics_publications / total_publications
  ) %>%
  ungroup()

# Figure 1
figure1 <- ggplot(
  by_year,
  aes(x = publication_year, y = proportion_genetics)
) +
  geom_line(alpha = 0.6) +
  geom_smooth(
    method = "loess",
    se = FALSE
  ) +
  scale_y_continuous(
    labels = scales::percent_format(accuracy = 1)
  ) +
  labs(
    title = "Trend in genetics content in selected wildlife journals",
    x = "Year",
    y = "Articles containing genetics terms"
  ) +
  theme_classic() +
  theme(
    plot.title = element_text(hjust = 0.5)
  )

figure1

ggsave(
  "output/figures/figure1.png",
  plot = figure1,
  width = 7,
  height = 5,
  units = "in",
  dpi = 300
)

ggsave(
  "output/figures/figure1.pdf",
  plot = figure1,
  width = 7,
  height = 5,
  units = "in"
)
