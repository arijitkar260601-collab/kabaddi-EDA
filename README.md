# 🏟️ Pro Kabaddi League – EDA with Statistics

Exploratory data analysis of **684 Kabaddi matches / 66k+ match events** using Python (pandas, NumPy, Matplotlib, Seaborn, SciPy).
The project goes beyond descriptive charts: it validates join keys, fixes a team-attribution problem in the raw event feed, and backs findings with hypothesis tests.

## Questions answered
1. How are match events distributed and how often do raids succeed?
2. Do do-or-die raids differ from normal raids? *(chi-square test)*
3. How does raid success change over match time?
4. Is there a statistically significant home advantage? *(binomial + paired t-test)*
5. Which team stats correlate most with winning?
6. Who are the top teams and players (with minimum-match filters)?

## Highlights of the approach
- **Data integrity checks before merging** – found that `team_id` is empty for raid events (raids use `raiding_team_id`); built a single `acting_team_id` so team/home-away analysis covers every event instead of ~20%.
- **Principled cleaning** – negative raid points flagged and set to NaN rather than silently clipped; no cross-match forward-fill of the clock; no meaningless zero-filling of player aggregates.
- **Outliers analysed on meaningful units** (team score per match, player points per match) and kept with justification.
- **Statistical testing** – chi-square, binomial and paired t-tests with effect sizes / confidence intervals.

## Results
_Run the notebook and paste the output of the final "Key findings" cell here, e.g.:_

| Metric | Value |
|---|---|
| Raid success rate | … |
| Do-or-die vs normal success | … |
| Home win rate (excl. draws) | … |
| Strongest win correlate | … |

![Home advantage](images/04_home_advantage.png)
![Raids over time](images/03_raids_over_time.png)

## Run it
```bash
git clone https://github.com/<your-username>/kabaddi-eda.git
cd kabaddi-eda
pip install -r requirements.txt
# put the 4 CSVs in ./data  (see data/README.md)
jupyter notebook Kabaddi_EDA.ipynb
```

## Repo structure
```
├── Kabaddi_EDA.ipynb   # full analysis
├── data/               # CSVs (git-ignored)
├── images/             # exported charts used in this README
└── requirements.txt
```

## Next steps
Predict raid outcome (success / empty / fail) from do-or-die status, match time, and team; build a player efficiency index; control for team strength in the home-advantage model.
