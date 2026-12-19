<div align="center">

<a href="https://github.com/Carm1ne6/quant-strategies">
  <img alt="quant-strategies: the quant playbook your AI runs. A Claude Astra agent, 14 fund strategies, 10 data bots and 10 desks for Claude Code and Grok Bot" src="assets/banner.png" width="100%">
</a>

<br/>

[![Stars](https://img.shields.io/github/stars/Carm1ne6/quant-strategies?style=flat-square&logo=github&color=e5322d)](https://github.com/Carm1ne6/quant-strategies/stargazers)
![Strategies](https://img.shields.io/badge/fund_strategies-14-e5322d?style=flat-square)
![Bots](https://img.shields.io/badge/data_bots-10-1f2328?style=flat-square)
![Desks](https://img.shields.io/badge/desks-10-1f2328?style=flat-square)
![Claude Astra](https://img.shields.io/badge/Claude_Opus_5.5-Astra_agent-d97757?style=flat-square&logo=claude&logoColor=white)
![Claude Code](https://img.shields.io/badge/Claude_Code-plugin-d97757?style=flat-square&logo=claude&logoColor=white)
![Grok Bot](https://img.shields.io/badge/Grok_Bot-1_message-000000?style=flat-square)
![Mode](https://img.shields.io/badge/mode-paper_first-1a7f37?style=flat-square)
[![License](https://img.shields.io/badge/license-MIT-1f2328?style=flat-square)](LICENSE)

[![Follow @carm1nee](https://img.shields.io/badge/Follow-@carm1nee-000000?style=for-the-badge&logo=x&logoColor=white)](https://x.com/intent/follow?screen_name=carm1nee)

</div>

---

## 🤐 What is this?

**The hedge fund playbook, opened up for your AI.** 34 skills for Claude Code and Grok Bot, every one of them runs, and an Astra agent on Claude that runs them all.

- 🤖 **An Astra agent on Claude that works the desk alone:** it reads the regime, checks what the funds bought, runs every strategy, kills what fails and leaves you one memo by morning. Server-side compaction lets one run keep going for hours.
- 🧠 **14 strategies the funds published themselves:** AQR's trend, carry and betting-against-beta, Bridgewater's All Weather, WorldQuant's 101 alphas, the Turtles' rules, Thorp's Kelly sizing, pairs trading and stat arb. Each one quotes its source and runs on free data.
- 🛰️ **10 data bots on the feeds funds watch:** what Citadel, Bridgewater and Renaissance bought last quarter, where hedge funds sit in futures this week, insider buys, short volume, the VIX curve and crypto funding. Official sources, no API keys.
- 🏦 **10 desks on the firms' own GitHub repos:** Jane Street, Goldman Sachs, BlackRock, Point72, Man Group, Microsoft and Google, plus Citadel Securities' FastFill rebuilt from the SEC's order and a market maker on a top model of Optiver's contest.
- 🏆 **The winning code** of contests run by Jane Street, Optiver and Two Sigma.

An idea needs data, a test on years it never saw, a price and a size before it reaches your paper account. And before any new strategy goes to paper, Jane Street's own tutor skill quizzes **you** until you can explain it.

## 🤖 The Astra agent on Claude

Astra runs on Claude Opus 5.5 (`claude-opus-5-5`), in Claude Code or straight on the Claude API. It reads [`AGENTS.md`](AGENTS.md) (Claude Code loads it through [`CLAUDE.md`](CLAUDE.md)), finds all 34 skills and works the night alone:

| Step | What it runs |
|---|---|
| 1. Reads the regime | `macro-regime` · `vix-term-structure` · `cftc-hedge-fund-positioning` |
| 2. Checks what the funds bought | `sec-13f-tracker` (Citadel, Jane Street, Renaissance, Bridgewater and 7 more) · `insider-buys` |
| 3. Runs every strategy | the 14 in `strategies/`, and kills what fails |
| 4. Sizes a paper book | `thorp-kelly-sizing`, capped like `bridgewater-all-weather` |
| 5. Leaves you one memo | `out/astra/<date>/memo.md`, every number copied from a file it made that night |

**In Claude Code**, on a Claude plan or an API key:

```bash
curl -fsSL https://claude.ai/install.sh | bash     # Windows: irm https://claude.ai/install.ps1 | iex
git clone https://github.com/Premieretie/quant-strategies && cd quant-strategies
./astra/setup.sh     # Windows: .\astra\setup.ps1
./astra/night.sh     # the whole desk, headless, memo by morning
./astra/desk.sh      # or talk to it
```

`ASTRA_EFFORT` sets the thinking effort (`low`, `medium`, `high`, `xhigh` (default) or `max`), `ASTRA_MODEL` the model and `ASTRA_BUDGET_USD` a spending cap for one night. The headless run uses `--permission-mode dontAsk`, so Claude can only do what [`.claude/settings.json`](.claude/settings.json) allows: read the repo, run `python` and write inside `out/`. Put `night.sh` in cron and it runs every night.

**On the API**, the same agent without Claude Code:

```bash
pip install -r astra/requirements.txt
ant auth login                     # or: export ANTHROPIC_API_KEY=...
python astra/agent.py              # claude-opus-5-5, effort xhigh, 8 hours max
python astra/agent.py --dry-run    # every step on real data, no key needed
```

`agent.py` uses the Anthropic Python SDK with adaptive thinking, prompt caching, server-side compaction for long nights and Anthropic's refusal fallback (`--no-fallback` turns it off). It can only run the bots and strategies, read inside `out/` and write inside `out/astra/`. There is no tool that places an order.

## ⚡ Install

**Claude Code**, two commands:

```text
/plugin marketplace add Carm1ne6/quant-strategies
/plugin install quant-strategies@quant-strategies
```

Then just say `run the desk`. Each skill also works by name, for example `/quant-strategies:aqr-tsmom` or `/quant-strategies:sec-13f-tracker`.

**Grok Bot**, one message:

```text
Clone https://github.com/Carm1ne6/quant-strategies into /workspace.
Read skills/head-of-desk/SKILL.md and run the desk from it.
Ask me for my limits first. Paper only.
```

**Straight from a terminal:**

```bash
pip install -r strategies/requirements.txt -r bots/requirements.txt
python strategies/aqr-tsmom/strategy.py
python bots/sec-13f-tracker/bot.py
```

---

## 🧠 The strategies

Each folder holds the rules exactly as the source states them, a script that downloads free data, runs the strategy with costs and prints today's positions, and a skill your agent can call.

| Firm | Strategy | In their own words |
|---|---|---|
| WorldQuant | **[worldquant-101-alphas](strategies/worldquant-101-alphas/SKILL.md)** <br><sub>86 of the 101 formulas, run on 65 large US stocks</sub> | *"the 101 alphas we present here are not "toy" alphas but real-life trading alphas used in production"* <sub>[paper](https://arxiv.org/abs/1601.00991)</sub> |
| AQR | **[aqr-tsmom](strategies/aqr-tsmom/SKILL.md)** <br><sub>time series momentum, sized to volatility</sub> | *"We document significant 'time series momentum' in equity index, currency, commodity, and bond futures for each of the 58 liquid instruments we consider."* <sub>[paper](https://www.aqr.com/library/journal-articles/time-series-momentum)</sub> |
| AQR | **[aqr-century-trend](strategies/aqr-century-trend/SKILL.md)** <br><sub>1, 3 and 12-month trend blend</sub> | *"we construct an equal-weighted combination of 1-month, 3-month, and 12-month time-series momentum strategies for the 67 markets"* <sub>[paper](https://www.aqr.com/Insights/Research/Journal-Article/A-Century-of-Evidence-on-Trend-Following-Investing)</sub> |
| AQR | **[aqr-betting-against-beta](strategies/aqr-betting-against-beta/SKILL.md)** <br><sub>long low beta, short high beta</sub> | *"A betting-against-beta (BAB) factor, which is long leveraged low-beta assets and short high-beta assets"* <sub>[paper](https://www.aqr.com/Insights/Research/Journal-Article/Betting-Against-Beta)</sub> |
| AQR | **[aqr-momentum-rank](strategies/aqr-momentum-rank/SKILL.md)** <br><sub>cross-sectional momentum, rank-weighted</sub> | *"We find consistent value and momentum return premia across eight diverse markets and asset classes"* <sub>[paper](https://www.aqr.com/Insights/Research/Journal-Article/Value-and-Momentum-Everywhere)</sub> |
| AQR | **[aqr-carry-currency](strategies/aqr-carry-currency/SKILL.md)** <br><sub>FX carry on 9 currencies</sub> | *"A security's expected return can be decomposed into its "carry" and its expected price appreciation"* <sub>[paper](https://w4.stern.nyu.edu/facdir/lpederse/papers/Carry.pdf)</sub> |
| Bridgewater | **[bridgewater-all-weather](strategies/bridgewater-all-weather/SKILL.md)** <br><sub>equal risk across four economic seasons</sub> | *"It is as simple as holding four different portfolios each with the same risk"* <sub>[Bridgewater](https://www.bridgewater.com/resources/all-weather-story.pdf)</sub> |
| The Turtles | **[turtle-trading](strategies/turtle-trading/SKILL.md)** <br><sub>Dennis and Eckhardt's original breakout rules</sub> | Both breakout systems, N-based units, pyramiding and 2N stops, from the original rules <sub>[rules](https://www.tradingblox.com/originalturtles/originalturtlerules.pdf)</sub> |
| Edward Thorp | **[thorp-kelly-sizing](strategies/thorp-kelly-sizing/SKILL.md)** <br><sub>how much to bet on each trade</sub> | *"the optimal fraction of current capital which should be wagered on each play"* <sub>[paper](https://www.Gwern.net/doc/statistics/decision/2006-thorp.pdf)</sub> |
| Gatev, Goetzmann, Rouwenhorst | **[pairs-trading-gatev](strategies/pairs-trading-gatev/SKILL.md)** <br><sub>distance-method pairs</sub> | *"Find two stocks whose prices have moved together historically. When the spread between them widens, short the winner and buy the loser."* <sub>[paper](https://www.nber.org/papers/w7032)</sub> |
| Avellaneda, Lee | **[avellaneda-lee-stat-arb](strategies/avellaneda-lee-stat-arb/SKILL.md)** <br><sub>mean-reverting residuals, s-score entries</sub> | *"we consider the residuals, or idiosyncratic components of stock returns, and model them as a mean-reverting process"* <sub>[paper](https://math.nyu.edu/~avellane/AvellanedaLeeStatArb071108.pdf)</sub> |
| Fama, French | **[fama-french-factors](strategies/fama-french-factors/SKILL.md)** <br><sub>size and value, plus your tickers' factor exposure</sub> | *"the average return on the three small portfolios minus the average return on the three big portfolios"* <sub>[data library](https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/Data_Library/f-f_factors.html)</sub> |
| Bollerslev, Tauchen, Zhou | **[bollerslev-variance-risk-premium](strategies/bollerslev-variance-risk-premium/SKILL.md)** <br><sub>implied minus realised variance</sub> | *"the difference between implied and realized variances, or the variance risk premium"* <sub>[paper](https://www.federalreserve.gov/econres/feds/expected-stock-returns-and-variance-risk-premia.htm)</sub> |
| Almgren, Chriss | **[almgren-chriss-execution](strategies/almgren-chriss-execution/SKILL.md)** <br><sub>how a big order gets sliced</sub> | *"We consider the execution of portfolio transactions with the aim of minimizing a combination of volatility risk and transaction costs"* <sub>[paper](https://www.smallake.kr/wp-content/uploads/2016/03/optliq.pdf)</sub> |

## 🛰️ The bots

Each bot pulls one official feed, prints a short report and saves a file your agent can read. No keys, no logins.

| Bot | What it tells you | Source |
|---|---|---|
| **[sec-13f-tracker](bots/sec-13f-tracker/SKILL.md)** | What Citadel, Bridgewater, Renaissance, Two Sigma, D. E. Shaw, Millennium, AQR, Point72, Jane Street, Elliott and Man Group bought, added, cut and sold last quarter, and what most of them added | SEC EDGAR |
| **[cftc-hedge-fund-positioning](bots/cftc-hedge-fund-positioning/SKILL.md)** | Where hedge funds ("Leveraged Funds") sit in S&P, Nasdaq, Treasuries, euro, yen, VIX and Bitcoin futures, the weekly change and the 3-year percentile | CFTC |
| **[insider-buys](bots/insider-buys/SKILL.md)** | The biggest open-market insider purchases and companies where several insiders bought | SEC Form 4 |
| **[short-volume](bots/short-volume/SKILL.md)** | Today's short ratio on your tickers against their 20-day average | FINRA |
| **[macro-regime](bots/macro-regime/SKILL.md)** | Yield curve, credit spreads, financial conditions, Sahm rule, inflation and the fed funds rate in one regime table | FRED |
| **[factor-monitor](bots/factor-monitor/SKILL.md)** | How value, size, momentum, quality and betting-against-beta did over 1M, 3M, YTD and 1Y | Ken French library, AQR datasets |
| **[vix-term-structure](bots/vix-term-structure/SKILL.md)** | VIX9D, VIX, VIX3M, VIX6M and VVIX: contango or backwardation, and how rare today's shape is | Cboe |
| **[crypto-funding-oi](bots/crypto-funding-oi/SKILL.md)** | Funding and open interest on BTC, ETH, SOL and the top 20 perpetuals, with the extremes | Binance, Bybit, OKX |
| **[options-positioning](bots/options-positioning/SKILL.md)** | SPY and QQQ put/call ratios, the strikes with the most open interest and near-dated skew | Yahoo Finance |
| **[earnings-calendar-drift](bots/earnings-calendar-drift/SKILL.md)** | Who reports next, the estimate, the last surprise and how the stock moved after it | Yahoo Finance |

## 🏦 The desks

| # | Skill | Runs on | ⭐ | In their own words |
|:-:|---|---|--:|---|
| 1 | <img src="assets/logos/janestreet.png" width="18"> **[jane-street-gate](skills/jane-street-gate/SKILL.md)** | [janestreet/agent_skills](https://github.com/janestreet/agent_skills) | 18.2K | *"These skills are exported from our internal repository, where we use them day to day"* |
| 2 | <img src="assets/logos/citadel.png" width="18"> **[citadel-fastfill](skills/citadel-fastfill/SKILL.md)** | [Carm1ne6/citadel-fastfill](https://github.com/Carm1ne6/citadel-fastfill) | 102 | SEC Release 33-10280: Citadel Securities used "algorithmic strategies" to handle orders |
| 3 | <img src="assets/logos/goldmansachs.png" width="18"> **[goldman-risk-report](skills/goldman-risk-report/SKILL.md)** | [goldmansachs/gs-quant](https://github.com/goldmansachs/gs-quant) | 14.7K | *"It is created and maintained by quantitative developers (quants) at Goldman Sachs"* |
| 4 | <img src="assets/logos/blackrock.png" width="18"> **[blackrock-tuner](skills/blackrock-tuner/SKILL.md)** | [blackrock/HOLA](https://github.com/blackrock/HOLA) | 56 | *"A Python library for black-box optimization, backed by a Rust engine for speed"* |
| 5 | <img src="assets/logos/point72.png" width="18"> **[point72-streams](skills/point72-streams/SKILL.md)** | [Point72/csp](https://github.com/Point72/csp) | 498 | *"csp was developed at Point72 by the High Frequency Algo team"* |
| 6 | <img src="assets/logos/man-group.png" width="18"> **[man-group-tick-store](skills/man-group-tick-store/SKILL.md)** | [man-group/ArcticDB](https://github.com/man-group/ArcticDB) + [dtale](https://github.com/man-group/dtale) | 2.9K | dtale: *"D-Tale has been under active development at Man Numeric since 2019"* |
| 7 | <img src="assets/logos/microsoft.png" width="18"> **[microsoft-alpha-factory](skills/microsoft-alpha-factory/SKILL.md)** | [microsoft/qlib](https://github.com/microsoft/qlib) | 51.0K | *"Qlib is an open-source, AI-oriented quantitative investment platform"* |
| 8 | <img src="assets/logos/google.png" width="18"> **[google-forecast](skills/google-forecast/SKILL.md)** | [google-research/timesfm](https://github.com/google-research/timesfm) | 36.1K | *"a pretrained time-series foundation model developed by Google Research for time-series forecasting"* |
| 9 | <img src="assets/logos/optiver.png" width="18"> **[market-maker](skills/market-maker/SKILL.md)** | [nkaz001/hftbacktest](https://github.com/nkaz001/hftbacktest) | 5.2K | [orvp](https://github.com/michaelpoluektov/orvp): *"7th place submission for Optiver Realized Volatility Prediction competition on Kaggle"* |
| 10 | 🧠 **[head-of-desk](skills/head-of-desk/SKILL.md)** | all of the above | | runs the desks in order, reads the bots and sends one brief |

## 🏆 Contest code

Firms run these contests on their own data. The winning teams published their code.

| Contest | Run by | Solution | ⭐ | Place, as the solution states it |
|---|---|---|--:|---|
| [Market Prediction](https://www.kaggle.com/competitions/jane-street-market-prediction) (2021) | Jane Street | [Kaggle-Jane-Street-AE-MLP-xgb-TOP1](https://github.com/MingjieWang0606/Kaggle-Jane-Street-AE-MLP-xgb-TOP1) | 61 | *"the Jane Street Market Prediction 1th code"* |
| [Real-Time Market Data Forecasting](https://www.kaggle.com/competitions/jane-street-real-time-market-data-forecasting) (2024-25) | Jane Street | [kagglejanestreet](https://github.com/evgeniavolkova/kagglejanestreet) | 270 | full training code and [write-up](https://www.kaggle.com/competitions/jane-street-real-time-market-data-forecasting/discussion/556542) |
| [Trading at the Close](https://www.kaggle.com/competitions/optiver-trading-at-the-close) (2023-24) | Optiver | [9th-kaggle-optiver-trading-close](https://github.com/ChunhanLi/9th-kaggle-optiver-trading-close) | 73 | *"9th"* |
| [Trading at the Close](https://www.kaggle.com/competitions/optiver-trading-at-the-close) (2023-24) | Optiver | [kaggle-optiver-2024](https://github.com/osyuksel/kaggle-optiver-2024) | 19 | *"15th place submission as a solo entry"* |
| [Realized Volatility Prediction](https://www.kaggle.com/competitions/optiver-realized-volatility-prediction) (2021) | Optiver | [orvp](https://github.com/michaelpoluektov/orvp) | 7 | *"7th place solution"* |
| [Using News to Predict Stock Movements](https://www.kaggle.com/c/two-sigma-financial-news) (2018-19) | Two Sigma | [kaggle-two-sigma-winner](https://github.com/wonabru/kaggle-two-sigma-winner) | 14 | *"2nd Prize Winning Code"* |

<sub>Stars read from GitHub on December 11, 2026.</sub>

## 🔁 How a night runs

```text
21:30  bots                      13F, hedge fund futures positioning, insider buys, VIX curve, funding
22:00  man-group-tick-store      new candles into ArcticDB, every version kept
22:30  point72-streams           5 exchanges, gaps that survive fees on both sides
23:00  microsoft-alpha-factory   new factors on qlib, only test-year winners stay
23:30  strategies                trend, carry, BAB, 101 alphas, pairs: today's signals
00:00  google-forecast           30-day bands, graded against a naive forecast
01:00  blackrock-tuner           300 trials on 70% of history, one shot at the locked 30%
02:00  market-maker              GLFT quotes replayed tick by tick, queue and fees included
03:00  citadel-fastfill          where the slow public quote lagged the fast feeds
05:00  goldman-risk-report       volatility, drawdown, correlation and RSI flags
06:30  jane-street-gate          you get quizzed before a new strategy goes to paper
07:00  head-of-desk              one brief: killed · cleared · paper orders · P&L · risk left
```

Every idea moves **data → research → tuning → risk → gate → paper**. No desk grades its own work, the stricter answer wins, and a missing price, a failed test or a stale signal kills the idea. A night with zero trades is a good night if nothing passed.

## 💬 Ask in plain words

```text
What did Citadel, Renaissance and Bridgewater buy last quarter?
```

```text
Where are hedge funds positioned in S&P and Treasury futures this week?
```

```text
Run WorldQuant's 101 alphas and show me today's top and bottom names.
```

```text
Build Bridgewater's All Weather with ETFs and size it with Thorp's Kelly.
```

```text
Run the desk on BTC, ETH, NVDA and SPY with a $10K paper account.
```

## 🛡️ House rules

- **Paper first, always.** No live order before 100 paper trades and you typing `GO LIVE`.
- **0.5% risk per trade, 2% max loss a day, no leverage**, unless your limits are stricter. Hit a limit and the desk locks until you type `RESTART`.
- **Keys** live in your agent's secret store, never in a file, a chat or a log. A key that can withdraw is never accepted.

## 📂 Inside

```text
quant-strategies/
├── AGENTS.md                         Astra reads this first (CLAUDE.md points to it)
├── astra/                            night run, desk, setup and the Claude API agent
├── .claude/settings.json             what the headless Claude Code run may do
├── .claude-plugin/marketplace.json   one-command install in Claude Code
├── strategies/                       14 fund strategies + shared data and backtest code
│   ├── worldquant-101-alphas/        alphas.py · run.py · SKILL.md
│   ├── aqr-tsmom/                    strategy.py · SKILL.md
│   └── ...
├── bots/                             10 data bots on official feeds
│   ├── sec-13f-tracker/              bot.py · SKILL.md
│   ├── cftc-hedge-fund-positioning/  bot.py · SKILL.md
│   └── ...
└── skills/                           10 desks + head of desk
    ├── head-of-desk/SKILL.md
    ├── jane-street-gate/SKILL.md
    └── ...
```

Every strategy names the paper it comes from and quotes it. Every desk names the repos it runs on and quotes the line where the firm says it built them. This repo ships its own code and skills (MIT); each repo the desks run keeps its own license.

---

## ⭐ Support

If this helped you, **star the repo** so others can find it, and **[follow @carm1nee on 𝕏](https://x.com/intent/follow?screen_name=carm1nee)**.

<div align="center"><sub>Made by <a href="https://x.com/carm1nee">@carm1nee</a> · MIT</sub></div>
