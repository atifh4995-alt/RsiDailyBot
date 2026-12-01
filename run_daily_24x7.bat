@echo off
REM ============================================================
REM  Daily RSI-7 Scanner — 24/7 runner (Windows, bina GitHub ke)
REM ============================================================
REM  1. Is file par right-click -> Edit (Notepad) -> neeche apna
REM     TOKEN aur CHAT ID likho -> Save karo.
REM  2. Is file ko double-click karo — bot chalta rahega, har
REM     batch ke baad 5 minute wait, phir agla batch.
REM  3. PC ON rehna chahiye. PC ko Sleep par mat jane do:
REM     Settings -> Power -> Sleep: Never.
REM  4. Band karna ho to is window ko band kar do.
REM  5. 3 minute wait chahiye to neeche wali line mein
REM     --interval 180 likh do. (Bot default hi loop karta hai —
REM     --loop lagane ki zaroorat nahi.)
REM ============================================================

title Daily RSI-7 Scanner (24/7)
cd /d %~dp0

set TELEGRAM_BOT_TOKEN=APNA_TOKEN_YAHAN_LIKHO
set TELEGRAM_CHAT_ID=APNI_CHAT_ID_YAHAN_LIKHO

:loop
python rsi_scanner_daily.py
echo.
echo Bot band ho gaya — 10 second mein dobara start ho raha hai...
timeout /t 10 >nul
goto loop
