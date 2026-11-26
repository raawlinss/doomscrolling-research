# From the package root: Rscript code/prepare-headlines.R
# Requires the checked OSF input at data/raw/upworthy.csv.
args <- commandArgs(trailingOnly = TRUE)
source_path <- if (length(args)) args[1] else "data/raw/upworthy.csv"
fields <- c("clickability_test_id", "eyecatcher_id", "liwc_negemo", "clicks", "impressions")
header <- names(read.csv(source_path, nrows = 0))
stopifnot(all(fields %in% header))
raw <- read.csv(source_path, colClasses = ifelse(header %in% fields, NA, "NULL"),
                na.strings = c("", "NA"))
stopifnot(nrow(raw) == 53699L, length(unique(raw$clickability_test_id)) == 12448L,
          all(raw$clicks >= 0 & raw$clicks <= raw$impressions),
          all(raw$impressions > 0), all(is.finite(raw$liwc_negemo)))
raw$negative <- as.integer(raw$liwc_negemo > 0)
archive <- data.frame(variants = nrow(raw), tests = length(unique(raw$clickability_test_id)),
                      impressions = sum(raw$impressions), clicks = sum(raw$clicks))
write.csv(archive, "data/headline_archive_totals.csv", row.names = FALSE)

make_pairs <- function(rows, by_image) {
  rows$stratum <- if (by_image) rows$eyecatcher_id else "all"
  rows <- rows[!is.na(rows$stratum), ]
  sums <- aggregate(cbind(clicks, impressions) ~ clickability_test_id + stratum + negative,
                    data = rows, FUN = sum)
  sums$ctr <- 100 * sums$clicks / sums$impressions
  wide <- reshape(sums[c("clickability_test_id", "stratum", "negative", "ctr")],
                  idvar = c("clickability_test_id", "stratum"), timevar = "negative",
                  direction = "wide")
  wide <- wide[complete.cases(wide), ]
  wide$strata <- 1L
  rates <- aggregate(cbind(ctr.0, ctr.1) ~ clickability_test_id, data = wide, FUN = mean)
  counts <- aggregate(strata ~ clickability_test_id, data = wide, FUN = sum)
  paired <- merge(rates, counts, by = "clickability_test_id")
  data.frame(analysis = if (by_image) 2L else 1L, test_id = paired$clickability_test_id,
             comparable_strata = paired$strata, zero_ctr = paired$ctr.0, negative_ctr = paired$ctr.1)
}

pairs <- rbind(make_pairs(raw, FALSE), make_pairs(raw, TRUE))
stopifnot(!anyDuplicated(pairs[c("analysis", "test_id")]))
write.csv(pairs, "data/headline_trial_pairs.csv", row.names = FALSE)
