@echo off
rem Runs the rawfeed CLI with the gems of this project (Windows). Options go straight to rawfeed:
rem   bin\rawfeed config:translate -a codex -m gpt-6.1-terra -e low
bundle exec rawfeed %*
