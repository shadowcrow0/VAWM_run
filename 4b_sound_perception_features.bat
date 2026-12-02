@echo off
REM Step 4b: the same perception test with the Miller-Nicely feature-distance axis (1..5 differing features). ~6 minutes.
call "%~dp0_env.bat" || (pause & exit /b 1)
cd /d "%~dp0Visual_AudioWM"
"%PSYCHOPY_PY%" sound_perception_EN.py --axis features --require-headphones %*
REM The session's files go to the private GitHub repository (never to this public one; push_data.py checks).
REM If it prints NOT pushed, nothing is lost: run 7_push_data.bat later.
"%PSYCHOPY_PY%" push_data.py
pause
