@echo off
REM Step 4c: the SNR pilot (DECISIONS 24). Same perception test as step 4 on the d' axis, both syllables in
REM speech-shaped noise at one SNR. The experiment itself runs at +3 dB since 2026-11-26, so 3 is the value that
REM matches it (the earlier pilots used 0, 6 and 12). Same participant id for every run; each run saves
REM data\<id>_sound_perception_dprime_snr<dB>.csv. Wear the headphones.
call "%~dp0_env.bat" || (pause & exit /b 1)
cd /d "%~dp0Visual_AudioWM"
set "SNR=%~1"
if "%SNR%"=="" set /p SNR=SNR in dB (3 = the experiment's level): 
"%PSYCHOPY_PY%" sound_perception_EN.py --axis dprime --snr %SNR% --require-headphones
REM The session's files go to the private GitHub repository (never to this public one; push_data.py checks).
REM If it prints NOT pushed, nothing is lost: run 7_push_data.bat later.
"%PSYCHOPY_PY%" push_data.py
pause
