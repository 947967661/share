@echo off
setlocal enabledelayedexpansion
title 播放音视频
if "%1" neq "" set url=%1 && goto play
:start
set /p url=请输入视频地址然后回车（本地可托入）：
:play
ffplay -x 600 -y 400 -i "%url%"
cls
goto start