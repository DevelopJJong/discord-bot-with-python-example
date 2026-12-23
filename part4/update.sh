#!/bin/bash
set -e                                  # 중간에 하나라도 실패하면 멈춘다
cd ~/mybot
git pull
.venv/bin/pip install -r requirements.txt
sudo systemctl restart mybot
sleep 5                                 # 켜지자마자 죽는지 볼 시간을 둔다
systemctl status mybot --no-pager       # 잘 켜졌는지 한 번 보여 준다
