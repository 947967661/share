@echo off
setlocal enabledelayedexpansion
title 检测有效直播源
if "%1" neq "" set url=%1 && goto check
:start
set /p url=请输入视频地址然后回车（本地可托入）：
:check
for /f "tokens=* delims=" %%a in (%url%) do (
	echo 检测直播源：%%a
	for /f "tokens=1,2 delims=," %%i in ("%%a") do (
		ffmpeg -rw_timeout 1500000 -timeout 5000000 -ss 00:00:01 -y -i "%%j" -t 0.001 -s 352x240 -vframes 1 -f image2 ./temp.jpeg
		if exist "temp.jpeg" (
			echo %%a >>ok.txt
			copy /Y temp.jpeg images\%%i.jpeg
			del /q /s /f temp.jpeg
		) else ( 
			echo %%a>>fail.txt
		)
	)
)
pause

