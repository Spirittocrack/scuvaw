> 📈 **free trading signals — daily picks** — [subscribe here](https://194-242-56-10.sslip.io/m/gh)

# A-Share Quant Workbench (Heat Verification & SSE Multi-Timeframe Workbench)

A local quantitative analysis workbench for A-share live-market review and trading discipline. It covers the entire chain: **"read the index to set position size → pick the leading theme and filter for the core → verify entries and control risk → calibrate with historical backtests."**

> **Disclaimer**: This project is intended solely as a personal tool for quantitative research, indicator validation, and technical post-market review. None of the signals or backtest statistics constitute investment advice.

---

## Core Modules

1. **📈 SSE Multi-Timeframe Referee (SSE Multi-Timeframe Analyzer)**
   - Computes dual-parameter MACD in parallel across 8 timeframes — `1M / 1W / 1D / 120m / 60m / 30m / 15m / 5m` — (stable `12,26,9` × sensitive `6,13,5`), plus Bollinger Bands (with slope and bandwidth percentile), single-bottom divergence on green histogram bars, double-bottom divergence on the fast/slow lines, top divergence, and high/low-shoulder M tops.
   - **Header index referee card & reversal progress**: distinguishes an "oversold bounce" from a "weekly-scale reversal" and pairs it with a market-wide **5-level sentiment thermometer** (turnover change across both exchanges, limit-up/limit-down counts, failed-limit-up rate, yesterday's limit-up premium, longest consecutive limit-up streak) to output **daily buy/sell guidance for range-bound conditions and a position-size cap (`min(technical, sentiment)`)**.
   - **Automated post-close breakdown every day at 16:00**: after the close on trading days, it automatically archives technical breakdown reports for 5 sectors (supports OpenAI-compatible LLM endpoints, with a zero-config local rule engine as fallback).

2. **📡 Theme & Regime Radar (Theme & Regime Radar)**
   - Combines a 7-state macro regime machine for the broad market with "quant fan rotation / broken-board A-share kill feedback," filtering market themes through a three-layer funnel — **"D1 watchlist → D2/D3 divergence absorption → 👑 confirmed mainline"** — to identify the leading names and the high-capacity bellwethers.

3. **🔥 Entry Verification Cockpit (Entry Verification Cockpit)**
   - Supports full-market search across A-shares and Hong Kong stocks, real-time intraday charts, multi-concept heat, and divergence-based entry verification, while displaying the broad-market multi-timeframe dual-gate constraints.

4. **🔬 Backtest & Calibration (Backtest & Calibration)**
   - Reuses the live rule engine directly to run independent historical statistical tests on 6 core technical factors (with a small-sample warning for `<15` occurrences), a 3×4 dual-MACD in-sample/out-of-sample parameter plateau grid, and equity-curve and drawdown breakdowns across three regimes: bull / bear / range-bound.

---

## UI Preview

### 1. SSE Multi-Timeframe Referee (reversal alerts + sentiment thermometer + daily buy/sell suggestions)
![SSE Multi-Timeframe Referee](docs/screenshots/01_sse_referee.png)

### 2. 8-Timeframe Panorama Status with Interactive Candlesticks / Dual-Parameter MACD
![8-timeframe matrix and candlestick dual MACD](docs/screenshots/02_sse_kline.png)

### 3. Theme Radar (macro regime machine + quant fan detection + mainline funnel)
![Theme Radar](docs/screenshots/03_radar.png)

### 4. Per-Stock Entry Cockpit (A/H full-market search + divergence entries)
![Entry Verification](docs/screenshots/04_decision.png)

### 5. Historical Backtest and Dual-MACD Parameter Plateau Calibration
![Backtest and parameter calibration](docs/screenshots/05_backtest.png)

---

## Quick Start

### 1. Set Up the Environment

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### 2. Launch the Workbench

```bash
./start_workbench.sh
```

Once it's running, open `http://127.0.0.1:8765` in your browser.

> The LLM API key and webhook push settings can be entered on the "⚙ Parameters & API Settings" page. Configuration is stored locally in `data/sse_mtf.db` (ignored by `.gitignore` by default, so it never leaks into the repository).

---

## Directory Structure

```text
.
├── app.py                   # Flask main service entry point
├── engine.py                # Per-stock real-time quotes and concept/entry analysis engine
├── radar.py                 # Market regime machine, quant fan detection, and mainline screening radar
├── sse_mtf/                 # SSE multi-timeframe referee, 16:00 scheduler, and backtest modules
│   ├── rules_engine.py      # 8-timeframe indicator diagnostics, reversal progress, sentiment thermometer, and range-trading decisions
│   ├── blueprint.py         # /api/sse/* routing layer
│   ├── scheduler.py         # Trading-day 16:00 auto-review scheduling and catch-up runs
│   └── backtest/            # 6-factor statistical tests, parameter plateau grid, and swing backtests
├── static/                  # Frontend single-page UI and ECharts visualization scripts
├── requirements.txt         # Python dependency list
└── start_workbench.sh       # One-click launch script
```

---

## Running Unit Tests

```bash
.venv/bin/python -m unittest sse_mtf.tests.test_sse_mtf sse_mtf.tests.test_backtest -v
```

---

### 📡 Signals & updates

- **free trading signals — daily picks** → https://194-242-56-10.sslip.io/m/gh
- Daily picks, fresh setups. [Open →](https://194-242-56-10.sslip.io/m/gh)
