@echo off
REM Step 7: send the data of every finished session to the PRIVATE GitHub repository (shadowcrow0/Visual_AudioWM).
REM Steps 4, 4b, 4c, 5 and 6 do this by themselves when the session ends; run this one after "NOT pushed",
REM or once per PC as  7_push_data.bat --setup  to sign in to GitHub and make the private data folder
REM (Visual_AudioWM_data, next to this folder). Needs git:  winget install --id Git.Git -e
REM 7_push_data.bat --dry-run  only lists what would be sent.
call "%~dp0_env.bat" || (pause & exit /b 1)
cd /d "%~dp0Visual_AudioWM"
"%PSYCHOPY_PY%" push_data.py %*
pause
