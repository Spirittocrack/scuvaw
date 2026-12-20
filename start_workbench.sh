#!/usr/bin/env bash
# 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
cd "$(dirname "$0")"
echo "启动【热度验证工作台 · 含上证多周期技术分析系统】: http://127.0.0.1:8765"
exec ./.venv/bin/python app.py
