#!/bin/bash

cd /var/www/HackerNews/src
python3.10 -m venv .venv
cd /var/www/HackerNews/src/.venv/bin
./pip install -U -r /var/www/HackerNews/src/requirements.txt
