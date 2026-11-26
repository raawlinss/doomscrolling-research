# From the package root: Rscript code/analyze.R
# Uses base R only. IBM SPSS creates the score file and the comparison summaries.

options(stringsAsFactors = FALSE, scipen = 5)
scores <- read.csv("data/experiment_scores.csv")
outcomes <- c("positive", "negative", "optimism")
outcome_labels <- c("Positive affect", "Negative affect", "State optimism")
study_labels <- c("Twitter", "YouTube")
stopifnot(identical(names(scores), c("study", "arm", outcomes)))
stopifnot(identical(unname(as.integer(table(scores$study))), c(299L, 603L)))
stopifnot(all(scores$arm %in% c(1, 2, 4)))
stopifnot(all(vapply(scores[outcomes], function(x) all(is.na(x) | (x >= 1 & x <= 5)), TRUE)))

group_summary <- do.call(rbind, lapply(outcomes, function(outcome) {
  groups <- split(scores, list(scores$study, scores$arm))
  do.call(rbind, lapply(groups, function(rows) {
    x <- na.omit(rows[[outcome]])
    n <- length(x)
    margin <- qt(.975, n - 1) * sd(x) / sqrt(n)
    data.frame(study = rows$study[1], arm = rows$arm[1], outcome = outcome,
               n = n, mean = mean(x), sd = sd(x),
               lower = mean(x) - margin, upper = mean(x) + margin)
  }))
}))
row.names(group_summary) <- NULL
write.csv(group_summary, "results/r_group_summary.csv", row.names = FALSE)

contrasts <- do.call(rbind, lapply(1:2, function(study) {
  rows <- scores[scores$study == study, ]
  tests <- expand.grid(outcome = outcomes, arm = c(2, 1), stringsAsFactors = FALSE)
  result <- do.call(rbind, lapply(seq_len(nrow(tests)), function(i) {
    outcome <- tests$outcome[i]
    arm <- tests$arm[i]
    a <- na.omit(rows[rows$arm == arm, outcome])
    b <- na.omit(rows[rows$arm == 4, outcome])
    test <- t.test(a, b, var.equal = FALSE)
    pooled_df <- length(a) + length(b) - 2
    pooled_sd <- sqrt(((length(a) - 1) * var(a) + (length(b) - 1) * var(b)) / pooled_df)
    correction <- 1 - 3 / (4 * pooled_df - 1)
    difference <- mean(a) - mean(b)
    data.frame(study = study, arm = arm, outcome = outcome, n_arm = length(a),
               n_control = length(b), difference = difference,
               lower = test$conf.int[1], upper = test$conf.int[2],
               welch_t = unname(test$statistic), df = unname(test$parameter),
               p_raw = test$p.value, hedges_g = correction * difference / pooled_sd)
  }))
  result$p_holm <- p.adjust(result$p_raw, method = "holm")
  result
}))
write.csv(contrasts, "results/welch_contrasts.csv", row.names = FALSE)

anova_results <- do.call(rbind, lapply(1:2, function(study) {
  rows <- scores[scores$study == study, ]
  do.call(rbind, lapply(outcomes, function(outcome) {
    model <- aov(reformulate("factor(arm)", response = outcome), data = rows)
    tab <- anova(model)
    data.frame(study = study, outcome = outcome, df_arm = tab$Df[1],
               df_error = tab$Df[2], f = tab$`F value`[1], p = tab$`Pr(>F)`[1],
               eta_squared = tab$`Sum Sq`[1] / sum(tab$`Sum Sq`))
  }))
}))
write.csv(anova_results, "results/r_anova.csv", row.names = FALSE)

survey <- read.csv("data/survey_correlations.csv")
survey$lower <- tanh(atanh(survey$r) - qnorm(.975) / sqrt(survey$n - 3))
survey$upper <- tanh(atanh(survey$r) + qnorm(.975) / sqrt(survey$n - 3))
write.csv(survey, "results/survey_intervals.csv", row.names = FALSE)

if (file.exists("results/spss_group_summary.csv")) {
  spss <- read.csv("results/spss_group_summary.csv")
  audit <- merge(group_summary, spss, by = c("study", "arm"))
  comparisons <- do.call(rbind, lapply(outcomes, function(outcome) {
    rows <- audit[audit$outcome == outcome, ]
    data.frame(study = rows$study, arm = rows$arm, outcome = outcome,
               n_difference = rows$n - rows[[paste0("n_", outcome)]],
               mean_difference = rows$mean - rows[[paste0("mean_", outcome)]],
               sd_difference = rows$sd - rows[[paste0("sd_", outcome)]])
  }))
  stopifnot(nrow(comparisons) == 18L, all(abs(as.matrix(comparisons[4:6])) < 1e-7))
  write.csv(comparisons, "results/r_spss_audit.csv", row.names = FALSE)
}

# Figure typography and color are shared by all four charts.
ink <- "#13253B"
muted <- "#445B6D"
paper <- "#F7F5EF"
gridline <- "#DDDCD1"
rust <- "#AC4029"
teal <- "#087F78"
navy <- "#293F63"

begin <- function(name, height) {
  png(file.path("assets", name), width = 8.6, height = height, units = "in",
      res = 190, bg = paper)
  par(family = "sans", fg = ink, col.axis = muted, col.lab = muted,
      las = 1, bty = "n", lend = "round")
}

heading <- function(title, subtitle) {
  mtext(title, side = 3, outer = TRUE, adj = 0, line = 2.05,
        col = ink, font = 2, cex = 1.48)
  mtext(subtitle, side = 3, outer = TRUE, adj = 0, line = .68,
        col = muted, cex = .85)
}

begin("mood-by-condition.png", 4.55)
par(mfrow = c(1, 3), oma = c(1.6, 1, 4.6, 1), mar = c(3.7, 3.0, 2.0, 1.0))
for (i in seq_along(outcomes)) {
  plot(NA, xlim = c(.58, 3.42), ylim = c(1, 5), axes = FALSE,
       xlab = "", ylab = "", xaxs = "i", yaxs = "i")
  abline(h = 1:5, col = gridline)
  axis(2, at = 1:5, tick = FALSE, cex.axis = .82)
  axis(1, at = 1:3, labels = c("Control", "Kindness", "News"), tick = FALSE, cex.axis = .76)
  title(outcome_labels[i], adj = 0, cex.main = 1.08, col.main = ink)
  for (study in 1:2) {
    rows <- group_summary[group_summary$study == study & group_summary$outcome == outcomes[i], ]
    x <- match(rows$arm, c(4, 1, 2)) + c(-.11, .11)[study]
    color <- c(navy, teal)[study]
    segments(x, rows$lower, x, rows$upper, col = color, lwd = 2)
    points(x, rows$mean, pch = c(16, 18)[study], col = color, cex = 1.32)
  }
}
heading("How people felt after the exposure", "Two randomized COVID-19 studies | Arm means and 95% confidence intervals")
mtext("●  Twitter (n = 299)       ◆  YouTube (n = 603)       Scale range: 1 to 5",
      side = 1, line = .22, adj = 0, outer = TRUE, cex = .77, col = muted)
invisible(dev.off())

begin("news-versus-control.png", 5.25)
par(oma = c(1.05, 1.1, 4.6, 1.1), mar = c(4, 11.1, .8, 4.25))
rows <- contrasts[contrasts$arm == 2, ]
rows <- rows[order(match(rows$outcome, outcomes), rows$study), ]
y <- c(6.7, 5.9, 4.8, 4.0, 2.9, 2.1)
lim <- c(floor(min(rows$lower) * 5) / 5, ceiling(max(rows$upper) * 5) / 5)
plot(NA, xlim = lim, ylim = c(1.55, 7.25), axes = FALSE, xlab = "", ylab = "")
ticks <- seq(lim[1], lim[2], by = .2)
abline(v = ticks, col = gridline)
abline(v = 0, col = muted, lty = 2)
axis(1, at = ticks, labels = sprintf("%+.1f", ticks), cex.axis = .85, tick = FALSE)
mtext("Mean difference in scale points (news minus control)", side = 1, line = 2.65, cex = .91)
labs <- paste(outcome_labels[match(rows$outcome, outcomes)], study_labels[rows$study], sep = " / ")
text(lim[1] - .026, y, labs, xpd = NA, adj = 1, col = ink, cex = .80)
col <- c(navy, teal)[rows$study]
segments(rows$lower, y, rows$upper, y, col = col, lwd = 2.6)
points(rows$difference, y, pch = c(16, 18)[rows$study], col = col, cex = 1.48)
text(lim[2] + .049, y, sprintf("%+.2f", rows$difference), xpd = NA, adj = 0, col = ink, cex = .89)
heading("A drop in positive affect in both studies", "COVID news compared with no exposure | Welch estimates and 95% confidence intervals")
invisible(dev.off())

begin("doomscrolling-correlations.png", 4.5)
par(oma = c(.65, 1.1, 4.7, 1.1), mar = c(4.3, 10, .6, 4.1))
y <- 4:1
plot(NA, xlim = c(-.5, .5), ylim = c(.55, 4.45), axes = FALSE, xlab = "", ylab = "")
abline(v = seq(-.5, .5, .25), col = gridline)
abline(v = 0, col = muted, lty = 2)
axis(1, at = seq(-.5, .5, .25), labels = c("-.50", "-.25", "0", "+.25", "+.50"), tick = FALSE)
text(-.51, y, survey$outcome, xpd = NA, adj = 1, col = ink, cex = .86)
col <- ifelse(survey$r > 0, rust, teal)
segments(survey$lower, y, survey$upper, y, col = col, lwd = 2.8)
points(survey$r, y, col = col, pch = 16, cex = 1.45)
text(.54, y, sprintf("%+.2f", survey$r), xpd = NA, adj = 0, col = ink, cex = .89)
mtext("Pearson correlation with doomscrolling score", side = 1, line = 2.68, cex = .92)
heading("A survey links doomscrolling to distress", "Satici et al., Study III | 460 respondents | Approximate 95% Fisher intervals")
invisible(dev.off())

begin("feed-feedback.png", 4.2)
par(oma = c(.75, 1.1, 4.0, 1.1), mar = c(.4, .2, .2, .2))
plot.new()
plot.window(xlim = c(0, 1), ylim = c(0, 1), xaxs = "i", yaxs = "i")
x <- c(.145, .5, .855)
titles <- c("Open the feed", "Read or react", "Rank the next posts")
annotations <- c("A cue prompts a check", "A pause or click is logged", "Signals can change exposure")
for (i in seq_along(x)) {
  rect(x[i] - .133, .43, x[i] + .133, .78, border = gridline, col = "#FFFFFF", lwd = 1.25)
  text(x[i], .64, titles[i], font = 2, col = ink, cex = 1.03)
  text(x[i], .54, annotations[i], col = muted, cex = .72)
}
arrows(x[1:2] + .142, .6, x[2:3] - .142, .6, length = .095, lwd = 2, col = teal)
lines(c(x[3], x[3], x[1]), c(.40, .25, .25), lwd = 2, col = rust)
arrows(x[1], .25, x[1], .40, length = .1, lwd = 2, col = rust)
text(.5, .173, "A fresh update can give the reader a reason to check again", col = rust, cex = .91)
text(.5, .038, "Proposed feedback loop. Arrows show possible paths and have no measured effect size.", col = muted, cex = .76)
heading("How one check can lead to another", "Human threat monitoring meets a feed that learns from behavior")
invisible(dev.off())

source("code/analyze-headlines.R")
capture.output(sessionInfo(), file = "results/r_session_info.txt")
