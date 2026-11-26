# Sourced by analyze.R from the package root.
headline_pairs <- read.csv("data/headline_trial_pairs.csv")
headline_summary <- do.call(rbind, lapply(split(headline_pairs, headline_pairs$analysis), function(rows) {
  difference <- rows$negative_ctr - rows$zero_ctr
  test <- t.test(difference, mu = 0)
  data.frame(analysis = rows$analysis[1], tests = nrow(rows), strata = sum(rows$comparable_strata),
             zero_ctr = mean(rows$zero_ctr), negative_ctr = mean(rows$negative_ctr),
             difference_pp = mean(difference), lower = test$conf.int[1], upper = test$conf.int[2],
             t = unname(test$statistic), df = unname(test$parameter), p = test$p.value)
}))
write.csv(headline_summary, "results/headline_contrasts.csv", row.names = FALSE)

begin("headline-clicks.png", 4.35)
par(oma = c(.75, 1.1, 4.65, 1.1), mar = c(4.45, 9.5, .75, 3.8))
y <- c(2.05, 1.05)
lims <- c(min(0, floor(min(headline_summary$lower) * 20) / 20),
          ceiling(max(headline_summary$upper) * 20) / 20)
plot(NA, xlim = lims, ylim = c(.55, 2.55), axes = FALSE, xlab = "", ylab = "")
ticks <- pretty(lims, n = 5)
ticks <- ticks[ticks >= lims[1] & ticks <= lims[2]]
abline(v = ticks, col = gridline)
abline(v = 0, lty = 2, col = muted)
axis(1, at = ticks, labels = sprintf("%+.2f", ticks), tick = FALSE)
mtext("Difference in click-through rate (percentage points)", side = 1, line = 2.7, cex = .9)
text(lims[1] - .005, y + .085, c("Within headline test", "Within test and image"),
     xpd = NA, adj = 1, col = ink, cex = .85, font = 2)
text(lims[1] - .005, y - .16, paste(format(headline_summary$tests, big.mark = ","), "tests"),
     xpd = NA, adj = 1, col = muted, cex = .77)
segments(headline_summary$lower, y, headline_summary$upper, y, lwd = 2.8, col = c(rust, teal))
points(headline_summary$difference_pp, y, pch = c(16, 18), cex = 1.55, col = c(rust, teal))
text(lims[2] + .010, y, sprintf("%+.3f", headline_summary$difference_pp),
     col = ink, xpd = NA, adj = 0, cex = .86)
heading("Which headlines got more clicks?", "Upworthy | At least one negative word versus zero | Paired test averages and 95% intervals")
invisible(dev.off())
