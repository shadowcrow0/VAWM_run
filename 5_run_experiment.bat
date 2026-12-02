@echo off
REM Step 5: run the experiment (nochange variant: the non-calibrated dimension is fixed during calibration).
REM Add --audio-device "NAME" to force a device, --require-headphones to refuse speakers.
call "%~dp0_env.bat" || (pause & exit /b 1)
cd /d "%~dp0Visual_AudioWM"
"%PSYCHOPY_PY%" SFT_WM_nochange_EN.py --require-headphones %*
REM The session's files go to the private GitHub repository (never to this public one; push_data.py checks).
REM If it prints NOT pushed, nothing is lost: run 7_push_data.bat later.
"%PSYCHOPY_PY%" push_data.py
pause
