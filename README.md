# The next bad headline

**Doomscrolling, feed ranking, and what happens after we keep reading**

Research report and reproducible analysis · 27 November 2026

![A person in bed at night, lit by a smartphone](doomscrolling/assets/bedtime.jpg)

*Photograph by SHVETS production. The scene illustrates bedtime phone use. [Original photograph](https://www.pexels.com/photo/a-woman-using-a-mobile-phone-while-on-lying-on-the-bed-8036934/) · [Pexels license](https://www.pexels.com/license/)*

A warning appears on the screen. You open it to find out what happened. The first post gives you part of the answer, the replies point to a new development, and the next refresh offers another reason to stay. When the original question has been answered, what keeps the session going?

The strongest direct result in this report comes from two randomized studies of pandemic news. People in the COVID news arms reported less positive affect immediately after exposure than people assigned to a control with no exposure. The experiments also measured negative affect and optimism, and those outcomes behaved differently. Meanwhile, field experiments show that changing feed order changes what people are shown and how much they engage. The evidence for changes in brain structure from doomscrolling is much thinner: the brain studies discussed here measured social feedback and checking, and their designs leave lasting harm from negative-news scrolling unresolved. [Buchanan et al., 2021](https://doi.org/10.1371/journal.pone.0257728) · [Guess et al., 2023](https://doi.org/10.1126/science.abp9364) · [Maza et al., 2023](https://doi.org/10.1001/jamapediatrics.2022.4924)

| If you want to know… | Start here |
| --- | --- |
| Why a bad headline wins the next click | [Why do we keep looking?](#why-do-we-keep-looking) |
| Whether the feed learns from worry, curiosity, or both | [What does the algorithm learn?](#what-does-the-algorithm-learn) |
| How large the mood differences were | [Reanalysis of two experiments](#reanalysis-of-two-experiments) |
| What researchers measured in the brain, and what remains open | [The brain, attention, and sleep](#the-brain-attention-and-sleep) |
| How to test the questions the literature leaves open | [A study worth running next](#a-study-worth-running-next) |
| Where the data, formulas, and software outputs are | [Reproduce the analysis](#reproduce-the-analysis) |

## Where reading the news turns into doomscrolling

Here, **doomscrolling** means repeatedly seeking or consuming upsetting updates through a digital stream while finding it difficult to stop. The content, repeated checking, and the experience of continuing all matter. Someone reading evacuation instructions may have a clear reason to keep reading. Someone drawing the same alarming conclusions from twenty accounts after those instructions are clear is closer to the behavior under study. Sharma and colleagues developed 15-item and 4-item scales to capture the tendency. A score represents answers to a questionnaire. It gives researchers a way to compare respondents and leaves room for actual session logs to tell a different story. [Sharma, Lee & Johnson, 2022](https://doi.org/10.1037/tmb0000059) · [Ytre-Arne & Moe, 2021](https://doi.org/10.1080/1461670X.2021.1952475)

Four measurements recur in the literature. **Content exposure** counts what was shown or consumed. **Behavior** records opening, scrolling, reading, returning, or failure to stop at a self-set time. **Experience** asks why the person continued and what the session felt like. **Outcomes** include a mood score, sleep duration, or a task result. Minutes alone leave the content and purpose unknown. A symptom score and a disorder diagnosis also answer different questions. A useful study defines all four measurements before it interprets any of them. [Sharma, Lee & Johnson, 2022](https://doi.org/10.1037/tmb0000059) · [Buchanan et al., 2021](https://doi.org/10.1371/journal.pone.0257728)

## Why do we keep looking?

### A bad headline can carry useful information

Threat monitoring has an ordinary purpose. If a storm is closing roads, opening an alert can change what you do. When the threat is diffuse or far away, the next update may raise another question without giving you a decision to make. Uncertainty research describes processes such as anticipating possible threats, paying more attention to them, and having difficulty learning when a situation is safe. Applying that account to a feed suggests a testable prediction: an update that answers the question and gives a concrete action should reduce repeat checks more than an equally alarming update that leaves the question open. [Grupe & Nitschke, 2013](https://doi.org/10.1038/nrn3524) · [Ytre-Arne & Moe, 2021](https://doi.org/10.1080/1461670X.2021.1952475)

Soroka and colleagues showed real video news in an experiment across 17 countries. On average, participants reacted more strongly to negative coverage on physiological measures, with substantial individual variation. Skin conductance indexes arousal, and measures derived from heart rate can capture an orienting response. A person can pay close attention to a story they dislike or find unwelcome. The experiment helps explain why attention and enjoyment can part company. [Soroka, Fournier & Nir, 2019](https://doi.org/10.1073/pnas.1908369116)

### The click comes before the experience

Robertson and colleagues analyzed randomized headline tests from Upworthy. They estimated a **2.3% relative increase in click-through rate** for an extra negative word in a headline of average length. They describe a starting pool of roughly 105,000 headline variants and more than 370 million impressions. The confirmatory model used a filtered subset. Randomizing alternative headline versions supports an inference about headlines shown to readers. The word-level estimate additionally depends on the authors’ language measures and model, since versions may differ in more than one feature. A percentage increase in a click rate is relative to the original rate, and a click establishes that somebody opened the story. [Robertson et al., 2023](https://doi.org/10.1038/s41562-023-01538-4) · [Matias et al., 2021](https://doi.org/10.1038/s41597-021-00934-7)

The reanalysis asks a simpler question. **Within the same headline test, how much more often did people click versions that contained a negative-emotion word?** The confirmatory file contains **53,699 variants in 12,448 tests**, with **205,345,027 impressions** and **2,778,124 clicks**. Of those tests, 6,929 offered variants on both sides of the comparison. The average test-level click rates were **1.322%** for versions with zero negative terms and **1.374%** for versions with at least one, a difference of **+0.052 percentage points** (95% CI **+0.039 to +0.064**). Limiting comparisons to the same image within a test yielded **+0.053 percentage points** (95% CI **+0.040 to +0.066**, 6,691 tests). Other wording can still differ, so the comparison describes the headline versions as shown. [Source data](https://osf.io/uscpf/) · [R estimates](doomscrolling/results/headline_contrasts.csv) · [IBM SPSS paired tests](doomscrolling/results/spss_headline_tables.html)

![Upworthy chart comparing click rates within 6,929 headline tests and within 6,691 tests with matched images. Both point estimates are about 0.052 percentage points higher for variants with negative words.](doomscrolling/assets/headline-clicks.png)

*Figure 1. Each point is an average of within-test differences. Bars are 95% paired t intervals. Rates are percentages, so differences are in percentage points. Each eligible test receives equal weight.*

In a different dataset, Watson and colleagues linked 95,282 news articles to public activity on Facebook and Twitter. Negative articles were shared more on average. Publishers, stories, audiences, and distribution conditions varied. Comparing those patterns with the Upworthy tests raises a question for feed research: does a negative item gain most of its advantage when someone decides to read it, when someone decides to share it, or when a platform gives it another impression? Each step has a different denominator. [Watson et al., 2024](https://doi.org/10.1038/s41598-024-71263-z)

### The next refresh might pay off

A refresh sometimes delivers a useful update, social reassurance, or an explanation that was missing a minute ago. The relief can be brief when new uncertainty appears immediately afterward. This is one account of how a deliberate search becomes routine checking. Lindström and colleagues found evidence consistent with reward learning in social-media posting, and experimentally varied social rewards in a simulated platform. They measured behavior around rewards such as likes. The proposal that relief reinforces **negative-news checking** still needs direct measurement, ideally before and after individual checks. [Lindström et al., 2021](https://doi.org/10.1038/s41467-020-19607-x)

## What does the algorithm learn?

A ranked feed assembles candidate posts, predicts how a person may respond, and orders the eligible items. Policy, recency, account relationships and other constraints can affect what enters the list or where it appears. TikTok, for example, names watching in full, skipping, sharing, and commenting among its interaction signals. Meta describes several separate predictions and systems across its products. Those disclosures explain how a pause or a repeat watch might matter. Outside researchers usually need an experiment or access to exposure logs to determine how much it mattered in a particular session. [TikTok recommendation documentation](https://support.tiktok.com/en/using-tiktok/exploring-videos/how-tiktok-recommends-content) · [Meta ranking documentation](https://about.fb.com/news/2023/06/how-ai-ranks-content-on-facebook-and-instagram/)

![Three-step diagram. A cue prompts a feed check, a pause or click can be logged, and those signals can change which posts come next. A fresh update can prompt another check.](doomscrolling/assets/feed-feedback.png)

*Figure 2. A proposed feedback loop. The return arrow is a hypothesis. The diagram combines threat monitoring and observable ranking signals without assigning a universal score or weight to either.*

The distinction between **people choosing** and **the system selecting** matters. A person who already follows crisis news supplies a different candidate pool. The system chooses which items to show first. Those impressions constrain what the person can click, so training on clicks alone can inherit the effects of earlier ranking. A long pause on disturbing footage could express alarm, concern, curiosity, or approval. If the system treats several of those reactions as evidence of interest, two users who feel very differently can leave similar behavioral traces. The hypothesis is strongest where researchers measure what was available, what was shown, what the person did, and how they felt afterward. [TikTok recommendation documentation](https://support.tiktok.com/en/using-tiktok/exploring-videos/how-tiktok-recommends-content) · [Epstein et al., 2026](https://doi.org/10.1073/pnas.2610388123)

| Comparison | What changed | What the comparison can establish |
| --- | --- | --- |
| Facebook and Instagram, U.S. election, 2020 | Random assignment to reverse chronological feeds reduced time spent and activity. Exposure changed in several directions. Political and untrustworthy content exposure rose on both platforms and uncivil content exposure fell on Facebook. | Feed order can change use and exposure. The three-month estimates for several political attitudes were statistically inconclusive, and the study addressed political outcomes. [Guess et al., 2023](https://doi.org/10.1126/science.abp9364) |
| X, field experiment conducted in 2023 | Over seven weeks, switching from chronological to algorithmic ordering raised engagement and shifted some policy views. The reverse switch produced a different pattern, and account follows helped explain persistence. | Switching on a ranking system can have different effects from switching it off. The study measures the platform, sample, and political context in that experiment. [Gauthier et al., 2026](https://doi.org/10.1038/s41586-026-10098-2) |
| X, engagement and stated preferences | Researchers compared engagement-related values and what users said they wanted from their feed. | User approval and the actions ranking systems can readily observe can diverge. The comparison bears directly on which measures a ranking team chooses to optimize. [Epstein et al., 2026](https://doi.org/10.1073/pnas.2610388123) |
| A custom Twitter client | A small deployment tested interface changes and asked participants about absorbed, low-awareness use. | Stopping cues and interface choices deserve their own tests, separately from the ordering of posts. [Baughan et al., 2022](https://doi.org/10.1145/3491102.3501899) |

Infinite scroll affects a different part of the session. Pagination requires a decision to continue. An endless feed places the next item on screen without that decision. A chronological feed can still be endless, and a ranked feed can still have a clear pause. Putting a stopping cue and ranking order into separate experimental factors would show whether the number of exposures, the type of content, or their combination drives any change in mood or sleep. [Baughan et al., 2022](https://doi.org/10.1145/3491102.3501899) · [Guess et al., 2023](https://doi.org/10.1126/science.abp9364)

![A reader holds a folded newspaper in a quiet café](doomscrolling/assets/newspaper.jpg)

*A newspaper has a last page. In a digital feed, the decision to put the next story behind a pause belongs to the product. Photograph by Rob Bye. [Original photograph and CC0 terms](https://commons.wikimedia.org/wiki/File:Reading_newspaper_in_a_caf%C3%A9_(Unsplash).jpg)*

## Reanalysis of two experiments

Buchanan and colleagues assigned people to COVID news, COVID-related acts of kindness, or a no-exposure control for the published comparisons. The Twitter experiment presented a live feed for at least two minutes. The YouTube experiment used an approximately four-minute reaction video. The published cohorts were 299 and 603 people. Both studies asked about feelings **immediately afterward**. The archive also contains an amusement arm, outside the published three-arm comparisons used here. [Paper, procedures and Table 1](https://doi.org/10.1371/journal.pone.0257728) · [Twitter archive](https://doi.org/10.17605/OSF.IO/5YA9M) · [YouTube archive](https://doi.org/10.17605/OSF.IO/A584S)

![R chart of mean positive affect, negative affect, and state optimism in the control, kindness, and COVID news groups for both studies](doomscrolling/assets/mood-by-condition.png)

*Figure 3. Points are observed arm means. Intervals are 95% t intervals for individual means. Each outcome uses a 1–5 response scale. The contrast chart below gives intervals for differences directly.*

![R forest plot showing lower positive affect after COVID news in both studies. The six estimates and their intervals are given in the table below.](doomscrolling/assets/news-versus-control.png)

*Figure 4. Welch estimates with unadjusted 95% confidence intervals. Each dot is the mean for the COVID news arm minus the mean for the no-exposure control. The sign describes the score. A negative value for positive affect means less positive affect.*

| Outcome | Study | Difference and 95% CI | Hedges’ g | Holm-adjusted p |
| --- | --- | ---: | ---: | ---: |
| Positive affect | Twitter | **−0.36 [−0.60, −0.12]** | −0.41 | .023 |
| Positive affect | YouTube | **−0.33 [−0.49, −0.17]** | −0.40 | <.001 |
| Negative affect | Twitter | +0.20 [−0.03, +0.42] | +0.24 | .459 |
| Negative affect | YouTube | +0.19 [+0.01, +0.36] | +0.21 | .090 |
| State optimism | Twitter | −0.10 [−0.37, +0.16] | −0.11 | 1.000 |
| State optimism | YouTube | **−0.25 [−0.42, −0.08]** | −0.28 | .018 |

The positive-affect differences in both studies and the optimism difference in YouTube met the .05 criterion after adjustment. The YouTube news estimate for negative affect has an unadjusted interval above zero and an adjusted p value of .090. This is an instance where reading the interval and the multiplicity column together changes the interpretation. [Full R contrasts](doomscrolling/results/welch_contrasts.csv) · [IBM SPSS output](doomscrolling/results/spss_tables.html)

The consistent movement was in positive affect. Those items ask, for instance, how happy or pleased a person feels at that moment. Positive and negative affect are two scales. Feeling less cheerful can coexist with little change in sadness, anger, or fear. The Twitter and YouTube studies also used different formats and drew from different audiences. Comparisons of their effect sizes describe the observed samples and exposures. A claim that video causes a larger effect than text would require random assignment between otherwise comparable formats. [Buchanan et al., 2021](https://doi.org/10.1371/journal.pone.0257728)

The comparator matters. The no-exposure arm moved directly to the questions, so the news contrast includes spending time with the material. The kindness arm offers a more relevant comparison for content where duration and context matter, though it also differs in topic, tone, and presentation. The source paper reports lower negative affect in the YouTube kindness arm relative to control. The files include all 12 contrasts, including the kindness comparisons, with two-sided Welch tests and Holm adjustment across six comparisons in each study. The paper’s primary approach used three-arm ANOVAs and Bonferroni post-hoc tests. [Paper, Table 1 and discussion](https://doi.org/10.1371/journal.pone.0257728) · [Reanalysis results](doomscrolling/results/welch_contrasts.csv)

Participant recruitment differed between studies. Many Twitter participants had already expressed interest in participating in research, and the YouTube study drew viewers from the creators’ audiences. Post-assignment exclusions can also affect comparability if completion depends on what was shown. Neither setup followed a person’s usual personalized feed through repeated days. The most defensible interpretation concerns a brief crisis-news exposure in those samples and a mood report right afterward. [Study methods](https://doi.org/10.1371/journal.pone.0257728)

## Distress, worry, and the return to the feed

In a survey of 460 people, Satici and colleagues found that higher doomscrolling scores went with higher psychological distress and lower life satisfaction, mental well-being, and harmony in life. Participants reported their own habits and well-being during the same study. Distress could lead someone to monitor bad news, the news could increase distress, and shared influences such as personal exposure to a crisis could affect both. A model that draws arrows between scores measured at one time still has that timing problem. [Satici et al., 2023](https://doi.org/10.1007/s11482-022-10110-7)

![R chart of four correlations from Satici and colleagues. Psychological distress is positively associated with doomscrolling. Three well-being measures are negatively associated.](doomscrolling/assets/doomscrolling-correlations.png)

*Figure 5. The four coefficients are published Pearson correlations from the same sample. R computes approximate Fisher confidence intervals from the displayed correlations and the reported sample size. The four estimates share participants and are statistically dependent. [Source table and methods](https://pmc.ncbi.nlm.nih.gov/articles/PMC9580444/)*

Shabahang and colleagues found associations with existential anxiety in samples from Iran and the United States. Existential anxiety concerns threats to meaning, security, or existence. It is distinct from the immediate positive-affect change in the lab and from a diagnostic interview. Two samples extend the question beyond one national setting. A direct comparison of their effect sizes would need evidence that the measures work similarly in each sample. [Shabahang et al., 2024](https://doi.org/10.1016/j.chbr.2024.100438)

Studies following people over time make the direction of events easier to inspect. Thompson and colleagues tracked media exposure and distress following two U.S. mass-violence events. They observed a pattern consistent with a cycle: earlier media exposure predicted later distress, and distress and worry predicted subsequent media use after another event. A prospective daily-diary study in sexual and gender minority people examined COVID news exposure and internalizing symptoms, making day-to-day timing visible in a population often omitted from general surveys. The experiences of participants and their exposure in these settings are specific. Time ordering helps distinguish possibilities while leaving time-varying confounding, such as the severity of news that day. [Thompson et al., 2019](https://doi.org/10.1126/sciadv.aav3502) · [Prospective daily news-exposure study](https://pubmed.ncbi.nlm.nih.gov/38737889/)

In a two-wave study of 301 adolescents in Türkiye, higher baseline scores on a measure of problematic social media use predicted more doomscrolling two months later. The reverse path was statistically inconclusive. This moves the question from minutes to which habits were present first. Two observations per person leave room for stable traits and changes between observations to explain some of the relationship. A study of climate-news doomscrolling also distinguished general tendencies from repeated checking about a specific threat. That distinction is worth keeping when comparing outbreaks, conflicts, and events with direct consequences for the reader. [Akat & Hamarta, 2025](https://doi.org/10.1080/10550887.2025.2504231) · [Dominguez-Rodriguez et al., 2025](https://doi.org/10.1016/j.actpsy.2025.104925)

### How much do studies agree?

Li and Yin’s 2026 review located **44 studies**. Twenty-one studies contributed to its primary meta-analyses. The pooled correlations were about **+.35 for anxiety**, **+.35 for depression**, **+.51 for distress**, **−.29 for psychological well-being**, and **−.25 for life satisfaction**. Study estimates varied considerably. Four of the five studies contributing to the distress estimate came from Türkiye, and the authors rated certainty as very low across all five outcomes. A separate scoping review mapped similar gaps in experimental and intervention work. The pooled values are the review authors’ estimates. The R figure above uses a single survey and should be read with its own sample and scope in mind. [Li & Yin, 2026](https://doi.org/10.3389/fpsyg.2026.1893800) · [Avcı et al., 2026](https://doi.org/10.29329/jsomer.102)

## The brain, attention, and sleep

### What happens during an alarming update?

An unexpected warning can produce an orienting response: attention shifts toward the cue, and arousal may rise. In human anxiety research, threat anticipation involves interacting systems that include the amygdala and anterior insula, alongside systems that regulate attention and action. That is a reasonable account of what an alarming update *might* recruit. The COVID news experiments measured feelings. The cross-national news experiment measured peripheral physiology. Each approach gives information about a different level of response. An experiment measuring neural activity during repeated negative-news checks would be needed to connect those levels directly. [Grupe & Nitschke, 2013](https://doi.org/10.1038/nrn3524) · [Soroka, Fournier & Nir, 2019](https://doi.org/10.1073/pnas.1908369116) · [Buchanan et al., 2021](https://doi.org/10.1371/journal.pone.0257728)

### Do brain scans show weakening?

Maza and colleagues followed 169 adolescents over three years. Participants completed a task involving anticipation of social feedback during functional MRI. Habitual checking at baseline was associated with different trajectories of functional responses to social rewards and punishments, including in areas involved in salience, motivation, and cognitive control. Checking was self-reported, and adolescents entered the study with different habits. Structural shrinkage and loss of ability would require different measures and stronger evidence about cause. [Maza et al., 2023](https://doi.org/10.1001/jamapediatrics.2022.4924)

Sherman and colleagues manipulated how many likes appeared on photos in a simulated social feed and measured adolescents’ responses. Feedback about one’s own photos recruited reward-related regions in that task. Functional MRI usually measures blood-oxygenation changes related to neural activity. Dopamine concentration, receptor changes, and structural damage would each require separate measurements. Describing every repeated swipe as a dopamine spike skips the link between what the studies measured and what the claim asserts. [Sherman et al., 2016](https://doi.org/10.1177/0956797616645673) · [Logothetis, 2008](https://doi.org/10.1038/nature06976)

### Attention and memory can change during a task

Chiossi and colleagues tested prospective memory, the ability to remember an intended action after an interruption. Participants exposed to a rapidly switching short-video feed performed worse in that task. The materials and task allow an inference about an immediate interruption effect under those study conditions. They leave open how distressing material specifically affects attention and how long a decrement lasts. In a separate randomized trial, Castelo and colleagues blocked mobile internet on smartphones for two weeks and observed improvements on a sustained attention task and self-reported outcomes. That intervention changed several activities together, and adherence is important when judging the result. [Chiossi et al., 2023](https://doi.org/10.1145/3544548.3580778) · [Castelo et al., 2025](https://doi.org/10.1093/pnasnexus/pgaf017)

Three outcomes are worth measuring separately: losing track of an intention during a session, having trouble sustaining attention the next morning, and developing an enduring deficit. Studies of one episode inform the first. Sleep and next-day task measures can inform the second. Establishing the third would require baseline assessment, repeated follow-up, suitable controls, and evidence that any changes transfer to daily functioning. [Chiossi et al., 2023](https://doi.org/10.1145/3544548.3580778) · [National Academies, *Social Media and Adolescent Health*](https://doi.org/10.17226/27396)

### Why bed changes the question

An in-bed feed can push lights-out later, provoke a worry that stays with the reader, or expose the eyes to light at a sensitive time. These are different pathways. Brosnan and colleagues used objective measures in adolescents and found that screen use after getting into bed was associated with shorter sleep, especially for interactive use. Chang and colleagues used a controlled crossover design and found that evening reading on light-emitting eReaders altered melatonin timing, sleep, and next-morning alertness relative to print reading. Both inform mechanisms around bedtime. The size of any phone-scrolling effect would depend on when the person scrolls, the brightness and duration, and what else would have happened during that time. [Brosnan et al., 2024](https://doi.org/10.1001/jamapediatrics.2024.2914) · [Chang et al., 2015](https://doi.org/10.1073/pnas.1418490112)

Camadan and Uzunoğlu’s study of 663 adults linked self-reported doomscrolling with poorer sleep quality and examined fear of missing out and anxiety around being without a phone. The authors found a statistical indirect path through anxiety about being without a phone. Because the measures were taken together, a temporal explanation remains open. Someone who is already awake and worried may also reach for the phone, making it important to record wake time and the first check separately. [Camadan & Uzunoğlu, 2026](https://doi.org/10.1186/s40359-025-03865-9)

## A study worth running next

The most interesting question is whether a person would trade a few seconds of uncertainty for a feed that ends more cleanly. A strong design tests that question alongside the commercial one: do the same changes lower return visits, and do they change what people learn?

| Open question | Proposed test | What to record |
| --- | --- | --- |
| Does a useful answer end the search? | Randomly vary whether a short news summary includes a verified resolution or an available action, while holding the story and overall tone fixed. | Whether the original question was answered, immediate mood, voluntarily requested additional updates, and factual recall. |
| Does ranking matter once the interface has a stopping cue? | Run a 2 × 2 trial with chronological versus behavior-ranked order and continuous versus visible end-of-batch cues. All groups draw from the same eligible story inventory. | Impressions by topic and tone, next-page requests, session length, self-reported difficulty stopping, and delayed recall. |
| Does the algorithm learn somebody’s distress or merely that they paused? | In a consented test feed, compare models with and without dwell signals, keeping candidate content and other policies fixed. Collect reactions and ratings on sampled exposures. | Dwell time, explicit endorsement and regret, repeated exposure to distressing topics, topic diversity, and a post-session mood rating. |
| Does late scrolling disturb sleep, or does sleeplessness start the session? | Collect timestamped bedtime diaries and passive sleep estimates over several weeks. Randomly offer an in-bed stopping cue on some nights. | Time in bed, first check, sleep onset, next-morning alertness, and the likelihood of checking again after waking. |

**Protocol.** Use adults who already read digital news. Begin with a baseline week, followed by two weeks of assigned feed conditions and a follow-up week. Measure baseline news use and distress before randomization. Use one primary endpoint, such as post-session positive affect averaged over the intervention period. Record attention and sleep as prespecified secondary endpoints. Block randomization by baseline use where feasible, retain treatment assignment in the primary analysis, and report how often people encounter and use the assigned features. Estimate ranking and stopping-cue effects plus their interaction with participant-level clustering or a mixed model. Plan the sample using pilot estimates of variance, repeated-measure correlation, a minimum worthwhile change, and dropout. [Buchanan et al., experimental measures](https://doi.org/10.1371/journal.pone.0257728) · [Baughan et al., interface design](https://doi.org/10.1145/3491102.3501899)

**Data collection.** Record only the information needed to distinguish exposure, behavior, and outcome. Store study IDs, timestamps at appropriate precision, and coded story features. Give participants a means to skip a story or leave the study, and define in advance how those cases enter the assigned-group analysis. Code overlapping story categories and track coder agreement on a shared sample. Use a comparison condition with access to public-interest news, and check factual recall so that a shorter session can be interpreted alongside what participants learned. A quiet feed that leaves someone uninformed is a different outcome from a quiet feed that answers their question. [Allcott et al., 2020](https://doi.org/10.1257/aer.20190658)

**What would change the conclusion?** If a stopping cue shortens visits and preserves recall without changing mood, the interface has changed the allocation of time. If the same content produces a smaller decline in positive affect when ordered differently, order has changed the experience. If users click one version more and later report more regret, the study has identified a reason to inspect the ranking objective. Record all three outcomes so any trade-off is visible.

## Reproduce the analysis

### Files and checks

| File | Contents |
| --- | --- |
| [experiment_scores.csv](doomscrolling/data/experiment_scores.csv) | Participant-level outcome scores from the two public experiments. Includes only study, arm, and three outcome scores. |
| [survey_correlations.csv](doomscrolling/data/survey_correlations.csv) | Four published correlations and the sample size from Satici et al., Study III. |
| [headline_trial_pairs.csv](doomscrolling/data/headline_trial_pairs.csv) · [archive totals](doomscrolling/data/headline_archive_totals.csv) | Upworthy test-level pairs and totals computed from the confirmatory file. |
| [prepare.sps](doomscrolling/code/prepare.sps) | Rebuilds the scores from the source `.sav` files using the authors’ scoring and eligibility rules, plus removal of an outcome-empty record. |
| [analyze.sps](doomscrolling/code/analyze.sps) | IBM SPSS one-way ANOVAs, Welch robustness tests, Bonferroni post-hoc tests, independent-sample t tests, and group summaries. |
| [prepare-headlines.R](doomscrolling/code/prepare-headlines.R) · [headlines.sps](doomscrolling/code/headlines.sps) | Rebuilds the paired headline data from the OSF archive and tests the contrasts in IBM SPSS. |
| [analyze.R](doomscrolling/code/analyze.R) | Base R group estimates, ANOVAs, Welch differences, standardized effects, multiplicity adjustment, survey intervals, and figures. |
| [Data and methods](doomscrolling/METHODS.md) | Source checksums, field definitions, commands, formulas, and software checks. |
| [SPSS statistical tables](doomscrolling/results/spss_tables.html) · [R ANOVA](doomscrolling/results/r_anova.csv) · [R Welch contrasts](doomscrolling/results/welch_contrasts.csv) | Outputs from the fitted analyses. |

```bash
cd doomscrolling
Rscript code/analyze.R
```

Run the command from the `doomscrolling/` directory. In IBM SPSS Statistics, set the working directory to that same directory and run `code/analyze.sps` and `code/headlines.sps`. [Data and methods](doomscrolling/METHODS.md) gives instructions for rebuilding the analytical datasets from OSF.

## How sources were selected

This is a narrative evidence review with reproducible secondary analysis. Searches covered doomscrolling measurement, negative news and mood, clicking and sharing, platform field experiments, social reward, functional imaging, attention, and sleep. For causal questions, the report prioritizes randomized studies with measured outcomes. For questions about recurrence and timing, it uses diary and longitudinal designs. Cross-sectional estimates describe observed relationships. Platform documentation describes stated inputs and product behavior. The quantitative work reports each outcome in its original unit.

The English copy was edited with plain verbs, concrete subjects, explicit study designs, and named measures. Research on vocabulary in biomedical abstracts and generated scientific text informed the edit. Those frequency studies describe patterns in collections of texts and provide no test of who wrote an individual sentence. [Kobak et al., 2025](https://doi.org/10.1126/sciadv.adt3813) · [Juzek & Ward, 2025](https://aclanthology.org/2025.coling-main.426/)

## References

[Annotated bibliography](doomscrolling/REFERENCES.md) · [Source datasets and checksums](doomscrolling/METHODS.md#rebuild-from-osf)
