# Daily RSI-7 Scanner — Beginner Setup Guide (Bilkul Free)

**Ye DAILY bot hai — weekly bot ki copy, sirf timeframe badla hai.**

| Cheez | Weekly bot | Daily bot (yeh) |
|---|---|---|
| Timeframe | Weekly (1w candles) | **Daily (1d candles)** |
| RSI | Weekly RSI-7 | **Daily RSI-7** |
| Levels | Bullish > 57 🟢 / Bearish < 43 🔴 | **Wahi** — > 57 🟢 / < 43 🔴 |
| Live price | Closing candle ka wait nahi | **Wahi** |
| No repeat | state.json se | **Wahi** |
| Batches | 100 coins har 5 min, 6 batches = 30 min cycle | **Wahi — v3 mein ~56 batches = ~4h 40min cycle** |
| Har batch ke baad status | Signal ho ya na ho | **Wahi** |
| Fail-safe + Skip rule | ⚠️ error / coin skip | **Wahi** |
| Coins | Binance Futures tamam USDT Perpetual (~516) | **Wahi — v3 mein Binance + Bitget + Gate.io, futures + spot (~5,600 coins)** |

**Farq sirf itna hai:** RSI daily candles par nikalta hai. Is liye **signal weekly bot se zyada aayenge** — daily RSI roz badalta hai, weekly wala hafte mein aahista badalta hai. Ye normal hai, koi kharabi nahi.

**24/7 loop mode (1 Dec 2026):** Bot ka **default hi loop hai** — bas `python rsi_scanner_daily.py` chalao (koi flag nahi), bot ek batch karega, **5 minute wait** karega, phir agla batch, kabhi band nahi hoga. Poora cycle ~4h 40min (56 batches). 3 minute chahiye to `--interval 180`. GitHub par workflow `--once` use karta hai (ek batch, phir band — GitHub khud 5 min baad dobara jagata hai). Neeche "PC par 24/7 chalana" dekho.

**Test kiya hua (1 Dec 2026, live Binance Futures data par):** Batch 1/6 dry-run — 100 coins scan, 0 signal (pehla run baseline set karta hai), rotation agle batch par gaya ✅

**v3 update (1 Dec 2026) — multi-exchange:** Daily bot bhi ab Binance + Bitget + Gate.io, futures + spot, ~5,600 coins scan karta hai (har coin ek dafa, priority Binance Futures > Binance Spot > Bitget Futures > Bitget Spot > Gate Futures > Gate Spot). Batch 1/25 dry-run — 100 coins, 0 skip, 0 signal (baseline). Closes: Binance Futures 25, Binance Spot 17, Bitget Futures 12, Gate Futures 6, Gate Spot 40. Cross-check: A47 (sirf Gate.io) Daily RSI 39.62 — bot aur seedha Gate se nikala hua RSI bilkul barabar (39.62 = 39.62) ✅; 0G Daily RSI 43.91 ✅. Bitget spot ki list is VM se kabhi timeout hoti hai — us waqt us ke coins us run mein nahi aate, agle run mein aa jate hain; GitHub Actions par alag network hai. Pehla poora cycle baseline hai (v3 upgrade ke baad).

---

## Zaroori: Alag repo banao!

Weekly bot aur daily bot ko **ek hi GitHub repo mein mat daalo** — dono ki `state.json` aur `rotation.json` files ke naam ek jaise hain, woh aapas mein mil jayengi aur dono bot kharab ho jayenge.

- Weekly bot ka repo: `crypto-rsi-scanner` (pehle wala)
- Daily bot ka repo: **`crypto-rsi-scanner-daily`** (naya, alag)

## Step 1 — Telegram Bot (2 minute)

**Naya bot banane ki zaroorat nahi.** Wahi bot aur wahi Chat ID use karo jo weekly bot ke liye banaya tha — message mein **"Daily RSI (7)"** likha hoga, is liye pata chal jayega ke ye daily bot ka signal hai, weekly ka nahi.

Agar phir bhi alag bot chahiye to Telegram par **@BotFather** se `/newbot` kar ke dusra bot banao aur us ka token use karo.

## Step 2 — GitHub par naya repo banao (3 minute)

1. [github.com](https://github.com) par login karo.
2. Upar `+` → **New repository** → naam do: `crypto-rsi-scanner-daily` → **Public rakho** (public repo par Actions minutes free hain; private repo par 2,000 minutes/month ki limit hai aur 5-min schedule ~7 din mein quota kha jayega) → **Create repository**.
3. Is zip ko apne PC par extract karo: `crypto-rsi-scanner-daily.zip`.
4. Repo page par **"uploading an existing file"** par click karo, phir extract ki hui folder ki **saari files aur `.github` folder** ko drag kar ke wahan chhoro → **Commit changes** dabao.
   - Zaroori files: `rsi_scanner_daily.py`, `requirements.txt`, `state.json`, `rotation.json`, aur `.github/workflows/scanner.yml`
5. **Token ko kabhi repo mein file ke andar mat likhna.** Token sirf Secrets mein jayega (agli step).

## Step 3 — Secrets daalo aur scanner chalao (2 minute)

1. Repo page par **Settings** → **Secrets and variables** → **Actions** → **New repository secret**.
2. Pehla secret:
   - Name: `TELEGRAM_BOT_TOKEN`
   - Secret: Telegram bot ka token (weekly wale ke liye jo banaya tha, wohi) → **Add secret**
3. Dusra secret:
   - Name: `TELEGRAM_CHAT_ID`
   - Secret: Tumhari Chat ID (weekly wali, wohi) → **Add secret**
4. Repo page par **Actions** tab kholo → **RSI Daily Scanner** dikhega → **Run workflow** → **Run workflow** dabao.
5. Run ke log mein aakhir mein aisa likha hona chahiye:
   `Batch 1/6 done — scanned 100, skipped 0, bullish: 0, bearish: 0. Agla batch: 2/6.`
   Telegram par pehla status message bhi aa jana chahiye: "📊 Batch 1/6 mukammal — koi signal nahi".
6. Is ke baad scanner **khud har 5 minute par chalega** — har run mein ek batch, phir sleep.

**Pehla poora cycle (30 minute, 6 batches) mein signal aana mushkil hai — ye SAHI hai.** Pehla cycle sirf baseline set karta hai. Us ke baad se sirf **naye** cross par alert aayega.

---

## Telegram message kaisa aayega?

**Bullish signal:**
```
🟢🟢🟢
BULLISH CROSSOVER
Coin: BTC / USDT
Price: $61,101.78
Daily RSI (7): 58.45 — crossed ABOVE 57
Time (PKT): 01 Dec 2026, 09:45:12 AM PKT
Live price par signal — closing candle ka wait nahi kiya.
```

**Bearish signal:** waisa hi, 🔴🔴🔴 ke saath, "Daily RSI (7): 41.20 — crossed BELOW 43".

**Har batch ke baad status (signal ho ya na ho):**
```
📊 Batch 2/6 mukammal — koi signal nahi
Coins scan kiye: 100 (BRETT se F tak)
Bullish: 0  |  Bearish: 0
Total Futures coins: 516  |  Agla batch: 3/6 (5 min mein)
Time (PKT): 01 Dec 2026, 09:57:21 AM PKT
Koi signal nahi — is batch mein koi coin 57 se upar ya 43 se neeche cross nahi hua.
```

Agar kisi coin ka data na mile to woh skip ho jata hai aur summary mein "Skip kiye: N coins" likha hota hai. Agar batch fail bhi ho jaye to ⚠️ error message aata hai — khamoshi nahi hoti.

---

## PC par 24/7 chalana (bina GitHub ke)

Zip mein `run_daily_24x7.bat` (Windows) aur `run_daily_24x7.sh` (Linux/VPS) bhi hai — bot band ho bhi jaye to khud dobara start ho jata hai.

**Windows PC par:**
1. Zip extract karo, `run_daily_24x7.bat` par right-click → Edit (Notepad) → `APNA_TOKEN_YAHAN_LIKHO` ki jagah apna bot token aur `APNI_CHAT_ID_YAHAN_LIKHO` ki jagah apni Chat ID likho → Save karo.
2. File ko double-click karo — bot chalne lagega, har batch ke baad 5 min wait.
3. **PC on rehna chahiye.** PC ko Sleep par mat jane do: Settings → Power → Sleep: Never. PC band ho to bot bhi band.
4. Band karna ho to us window ko band kar do.

**Linux / VPS par:**
1. `run_daily_24x7.sh` mein token aur Chat ID likho, phir `chmod +x run_daily_24x7.sh`.
2. Background mein chalao: `nohup ./run_daily_24x7.sh > scanner.log 2>&1 &`
3. Band karna ho to: `pkill -f rsi_scanner_daily.py`

**Free VPS chahiye (PC band rakhna ho to):** weekly bot wali guide ka section 7 dekho — Waifly (bina card, 24/7) aur Oracle/Google (card se verification) likhe hain. Un par yehi `.sh` chala do.

Pehli dafa sirf test karna ho to:
```
pip install requests
set TELEGRAM_BOT_TOKEN=tumhara_token
set TELEGRAM_CHAT_ID=tumhari_chat_id
python rsi_scanner_daily.py
```
(Koi flag nahi — bot default hi loop karta hai: batch, 5 min wait, agla batch.)

Aur options (weekly bot wale hi):
- `python rsi_scanner_daily.py --dry-run` — Telegram nahi bhejega, sirf print karega
- `python rsi_scanner_daily.py --batch 2` — sirf Batch 3 scan kare
- `python rsi_scanner_daily.py --all` — ek hi run mein tamam coins
- `python rsi_scanner_daily.py --test-telegram` — Telegram par test message

## Badalna kya ho to kya karein?

| Kya badalna hai | Kahan badlein |
|---|---|
| Ek batch mein coins (100 se 50 ya 200) | Workflow mein `BATCH_SIZE: "100"` badlo |
| Loop mode mein wait 5 → 3 min (ya koi aur) | `python rsi_scanner_daily.py --interval 180` (seconds mein) |
| Check ka waqt 5 → 15 min | `.github/workflows/scanner.yml` mein `*/5` → `*/15` |
| Batch status band karna | Workflow mein `SEND_SUMMARY: "true"` → `"false"` |
| Bullish level 57 → koi aur | `rsi_scanner_daily.py` mein `BULL_LEVEL = 57.0` |
| Bearish level 43 → koi aur | `rsi_scanner_daily.py` mein `BEAR_LEVEL = 43.0` |

## Masle aur hal

| Masla | Hal |
|---|---|
| Telegram par kuch nahi aa raha | Pehle bot ko **/start** bhejo. Phir test link try karo: `https://api.telegram.org/bot<TOKEN>/sendMessage?chat_id=<CHAT_ID>&text=test` |
| Hamesha Batch 1 hi scan ho raha hai | `rotation.json` commit ho raha hai ya nahi — Actions log mein "State wapas save karo" step dekho. Agar push fail ho to repo Settings → Actions → General → Workflow permissions ko **Read and write** karo. |
| Weekly aur daily ke signal mil gaye | Message mein **"Daily RSI (7)"** likha hota hai daily bot ka, **"Weekly RSI (7)"** weekly ka — is se pehchano. Dono ek hi bot se aa rahe hon to bhi farq saaf hai. |
| Pehle cycle mein 0 signal | Ye sahi hai — baseline set ho rahi hai. |
| Daily signal zyada aa rahe hain | Ye normal hai — daily RSI weekly se tez badalta hai, is liye cross zyada hote hain. |

## Files (Daily v1)

- `rsi_scanner_daily.py` — poora scanner (daily timeframe, weekly bot v2.2 jaisa)
- `run_daily_24x7.bat` — Windows par 24/7 chalane ke liye (double-click, bot khud restart)
- `run_daily_24x7.sh` — Linux/VPS par 24/7 chalane ke liye
- `requirements.txt` — sirf `requests`
- `state.json` — har coin ki aakhri state (repeat rokne ke liye) — shuru mein khaali `{}`
- `rotation.json` — agla batch kaun sa hai — shuru mein `{"next_batch": 0}`
- `.github/workflows/scanner.yml` — har 5 minute par GitHub Actions run (ek batch per run)
- `SETUP_GUIDE_URDU_DAILY.md` — yeh guide
