#!/bin/bash
# ============================================================
#  Daily RSI-7 Scanner — 24/7 runner (Linux / VPS, bina GitHub ke)
# ============================================================
#  1. Neeche apna TOKEN aur CHAT ID likho, phir:
#        chmod +x run_daily_24x7.sh
#  2. Background mein chalao:
#        nohup ./run_daily_24x7.sh > scanner.log 2>&1 &
#  3. Server/PC ON rehna chahiye. Band karna ho to:
#        pkill -f rsi_scanner_daily.py
#  4. 3 minute wait chahiye to neeche wali line mein
#     --interval 180 likh do. (Bot default hi loop karta hai —
#     --loop lagane ki zaroorat nahi.)
# ============================================================
cd "$(dirname "$0")"

export TELEGRAM_BOT_TOKEN="APNA_TOKEN_YAHAN_LIKHO"
export TELEGRAM_CHAT_ID="APNI_CHAT_ID_YAHAN_LIKHO"

while true; do
  python3 rsi_scanner_daily.py
  echo "Bot band ho gaya — 10 second mein dobara start ho raha hai..."
  sleep 10
done
