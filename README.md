# VAWM_run — everything needed to run the experiment, in one folder

> **Start here (Windows).** Pull the latest VAWM_run (or re-download the zip). Then run `0_setup_windows.bat`.
> If it still cannot find PsychoPy, it will ask for the path: open PsychoPy Coder, click the **Shell** tab at the
> bottom, run
> ```
> import sys; print(sys.executable)
> ```
> and paste the printed path (ends in `python.exe`). It is saved to `psychopy_path.txt` and every batch file uses it
> from then on. Then run `4c_sound_perception_snr.bat` / `5_run_experiment.bat` as before.

**Since 2026-11-26 every speech sound in the SFT experiment (`5_run_experiment.bat`) is mixed into speech-shaped noise
at +3 dB** (`SND_SNR_DB = 3.0` in `Visual_AudioWM/SFT_WM_nochange_EN.py`, line 51). Sessions run from an older copy of
this folder used clean speech and cannot be pooled with the new ones. The mixed wavs are written to
`Visual_AudioWM\data\<id>_snr\`; delete them after copying the csv files (each can be rebuilt from the SNR and seed
logged in its row). `3_check_everything.bat` prints the value in its group `[8]`.

**After every session the data are pushed to GitHub**, to the private repository `shadowcrow0/Visual_AudioWM` and never
to this public one. Steps 4, 4b, 4c, 5 and 6 end with `push_data.py`, which copies the new files of
`Visual_AudioWM\data\` into a private data folder next to this one (`Visual_AudioWM_data\`) and pushes them. Read its
last line: `pushed to …`, `nothing new`, or `NOT pushed` with the reason (then nothing is lost; run `7_push_data.bat`
when the network or the login works). Once per PC: install git (`winget install --id Git.Git -e`) and run
`7_push_data.bat --setup`, which opens the GitHub sign-in. Details: `RUN_ON_WINDOWS_CLI.md`, step 6b.

Windows from a terminal (PowerShell, every step explicit): `RUN_ON_WINDOWS_CLI.md`. Linux: `RUN_ON_LINUX.md` (SFT) and `Visual_AudioWM/RUN_GRTv3_ON_LINUX.md` (GRT). Mac, terminal: `RUN_ON_MAC.md` (both).

Copy this whole folder to the experiment PC (USB stick, OneDrive, anything). Nothing in it depends on where it
sits, except that **standalone PsychoPy must be installed**. The batch files find its `python.exe` themselves
(`_env.bat`); if they cannot, they ask once and remember the answer in `psychopy_path.txt`.

```
VAWM_run\
   0_setup_windows.bat        ONE-CLICK: find PsychoPy, install PyMC, probe audio, run both checks  (every new PC; steps 1-3 in one go)
   1_check_audio.bat          list the sound devices, open each one, play a 1 s tone   (every new PC)
   1b_set_audio.bat           remember the headphone device by name                     (every new PC)
   2_install_pymc.bat         install PyMC + nutpie into PsychoPy                        (once per PC, needs internet)
   3_check_everything.bat     one-click diagnostic of the whole chain                    (every new PC)
   4_sound_perception.bat     pure perception test of the consonants, ~6 min            (per participant, before the experiment)
   4b_sound_perception_features.bat   same test, Miller-Nicely feature-distance axis (1..5) (per participant)
   4c_sound_perception_snr.bat   step 4 on the d' axis with both syllables in noise; asks for the SNR (3 = the experiment's)
   5_run_experiment.bat       the real experiment                                        (per participant)
   5_run_experiment_robot.bat the same script with a simulated participant, no window    (optional self-test)
   6_run_grt.bat              the GRT experiment (GRTv3_ada_EN.py), headphones required   (per participant; no PyMC needed)
   6b_check_grt_audio.bat     self-check of the GRT sound mixing (snr_runtime.py)        (every new PC)
   7_push_data.bat            send the data to the private GitHub repository; steps 4-6 do it themselves at the end
                              (once per PC first: 7_push_data.bat --setup)
   Visual_AudioWM\            the scripts, the stimuli (wav), data\ output
                              stimuli\snr3\ = the same 192 tokens already mixed at +3 dB, for listening; the
                              experiment does not play them (it mixes fresh noise for every presentation)
   adaptiveSFT\               the model-fitting package the calibration uses
```

If a batch file says `PsychoPy python not found`, the new PsychoPy build keeps python.exe somewhere the scripts do not look. Open PsychoPy Coder, click the **Shell** tab, run `import sys; print(sys.executable)`, and paste the printed path when the batch file asks for it (or write it into `psychopy_path.txt` next to the batch files). It is saved and used from then on.

The scripts find `adaptiveSFT` because it sits next to `Visual_AudioWM`. Keep the two folders side by side.

## Step 0 — one-click setup (every new PC)

Double-click **`0_setup_windows.bat`**. It finds PsychoPy's python (`C:\Program Files\PsychoPy`, or pass the
folder as the first argument), installs PyMC + nutpie + `adaptiveSFT` (set `SKIP_INSTALL=1` to skip), lists and
opens the audio devices and plays the tone, runs the SFT diagnostic and the GRT sound self-check, and ends with
`READY` or `NOT READY: <which steps>`. Details go to `setup_log.txt`, `setup_sft_check.txt` and `audio_devices.json`
next to the bat. To pin the headphones in the same run: `0_setup_windows.bat "" "Headphones"`.
Steps 1–3 below are the same things one at a time, for when a single step needs redoing.

## Step 1 — find the headphones (every new PC)

Plug in the headphones, put them on, double-click **`1_check_audio.bat`**. You get a table like

```
 host: LAB-PC-03   (Windows 10)
 4 output device(s):
   idx  ch    rate  host API        name
     4   2   48000  WASAPI          Speakers (Realtek(R) Audio)
     7   2   48000  WASAPI          Headphones (Realtek(R) Audio)  <- headphones?
 opening each device:
   OK   Speakers (Realtek(R) Audio)  (opened)
   OK   Headphones (Realtek(R) Audio)  (opened)
 [audio] LAB-PC-03: using 'Headphones (Realtek(R) Audio)' (auto)
 [audio] playing a 1.0 s tone on 'Headphones (Realtek(R) Audio)' ...
```

- You hear the tone in the headphones and the chosen line names a headphone-like device → done.
- You hear nothing, or the chosen device is the speakers → find the headphone's name in the table and run
  **`1b_set_audio.bat "part of its name"`**, e.g. `1b_set_audio.bat "USB Audio"`. It plays the tone again on
  that device and remembers the choice in `Visual_AudioWM\audio_device.txt`, so every script will use it.
- No device at all → the sound driver or the headphone jack; nothing in this folder can fix that.

`5_run_experiment.bat` refuses to run on speakers (`--require-headphones`).

## Step 2 — install PyMC (once per PC, needs internet)

Double-click **`2_install_pymc.bat`**. It installs PyMC, numba, arviz, nutpie and the `adaptiveSFT` package into
PsychoPy's own package folder (`%APPDATA%\psychopy3\packages`), the only place PsychoPy Coder looks.
5–10 minutes. The last line should read `OK pymc 5.x nutpie 0.x`. The calibration fits a race model at the end of
each calibration block (about 30–70 s with nutpie); without this step the experiment stops at the first fit.

## Step 3 — check everything (every new PC)

Double-click **`3_check_everything.bat`**. It checks the Python environment, that `adaptiveSFT` is found, the
imports, a headless simulated calibration, a short real model fit, and the audio device. Every line should say
OK; a FAIL line prints what to do next.

## Step 4 — sound perception test (per participant, ~6 min)

Double-click **`4_sound_perception.bat`**. Two syllables, same talker, "same consonant? y / n", feedback, 120
trials (a FIXED table of 80 consonant pairs, `Visual_AudioWM\stimuli\sound_pairs.csv`: 5 dissimilarity levels x 16
target consonants, fixed talkers, plus 40 same trials; only the order is shuffled), no memory load. At the end it prints and saves hit rate, d' and median RT per confusion level
(`data\<id>_sound_perception.csv/.json`). This tells whether the participant can hear the consonant contrasts
at all; the 2026-11-03 pilot found the sound dimension at chance inside the memory task but discriminable here.

**`4b_sound_perception_features.bat`** runs the same test with a different axis: the number of Miller-Nicely
articulatory features (1–5) on which the two consonants differ, over all 120 pairs. Run both; if d' at distance
4–5 is clearly above the top level of step 4, the feature axis is the better sound dimension.

## Step 5 — run a participant

Double-click **`5_run_experiment.bat`**. Enter the participant id in the dialog. The session is:

```
 colour calibration   58 trials  (10 warm-up with feedback, 6 dE levels x 5 + 10 "same", 8 filler) → fit → colour H / L
 sound calibration    58 trials  (same structure on the consonant axis)                              → fit → sound H / L
 practice             2 study sets x 16 probes, feedback
 main task            6 blocks x 14 study sets x 16 probes  (AA x4, single-distractor x2 each, double x1 each)
```

About 17 min of calibration plus two fits, then about 80 min of main task. Keys: `y` = same, `n` = different.

Output, all in `Visual_AudioWM\data\`:

| file | what |
|---|---|
| `<id>_simple_calib_trials.csv` | every calibration trial (level, response, RT) |
| `<id>_simple_calib.json` | the fitted H / L for both dimensions, with warnings if they fell outside the presentable range |
| `<id>_simple_main.csv` | one row per probe in the main task (this is what the analysis reads) |
| `<id>_SFT_WM_<date>.csv / .psydat / .log` | PsychoPy's standard output, all phases |
| `<id>_sound_perception.csv / .json` | step 4 |

Every row also records `audio_device`. Copy the whole `data\` folder back after each session (data are not
part of this public repository).

Command-line options (append to the bat or run the script yourself):

| option | effect |
|---|---|
| `--audio-device "NAME"` | force this output device (must exist, else the script stops and lists the devices) |
| `--require-headphones` | stop instead of falling back to speakers (on in `5_run_experiment.bat`) |
| `--list-audio` | only print the device table and exit |
| `--robot --quick` | no window, simulated participant, short fits (self-test) |

## Running from PowerShell instead of the .bat files

Open PowerShell in the `Visual_AudioWM` folder (Shift + right-click → "Open PowerShell window here", or
`cd` there). PowerShell needs `&` in front of a quoted program path. One command per step:

```powershell
cd "C:\path\to\VAWM_run\Visual_AudioWM"
```

Step 1 — list the sound devices, open each, play a tone on the chosen one:

```powershell
& "C:\Program Files\PsychoPy\python.exe" audio_pick.py --probe --beep
```

Step 1b — remember the headphones by (part of) their name:

```powershell
& "C:\Program Files\PsychoPy\python.exe" audio_pick.py --set "Headphones" --beep
```

Step 2 — install PyMC + nutpie + the adaptivesft package into PsychoPy (once per PC):

```powershell
.\setup_pymc_coder.bat ..\adaptiveSFT
```

Step 3 — check everything:

```powershell
& "C:\Program Files\PsychoPy\python.exe" debug_adaptivesft_EN.py
```

Step 4 — sound perception test (~6 min):

```powershell
& "C:\Program Files\PsychoPy\python.exe" sound_perception_EN.py --require-headphones
```

```powershell
& "C:\Program Files\PsychoPy\python.exe" sound_perception_EN.py --axis features --require-headphones
```

Step 5 — the experiment (and the windowless self-test with a simulated participant):

```powershell
& "C:\Program Files\PsychoPy\python.exe" SFT_WM_nochange_EN.py --require-headphones
```

```powershell
& "C:\Program Files\PsychoPy\python.exe" SFT_WM_nochange_EN.py --robot --quick
```

Paste one line at a time (pasting a comment together with a command breaks the line). If PsychoPy is installed
elsewhere, replace the path. In the classic Command Prompt (cmd.exe) drop the leading `&`.

## If something fails

| symptom | cause / fix |
|---|---|
| `[audio] no device ... looks like headphones` | unusual headphone name → `1b_set_audio.bat "name"` |
| `[audio] no output device on ... matches 'X'` | the remembered device is not on this PC → `1b_set_audio.bat` again |
| `ModuleNotFoundError: pymc` at the end of a calibration block | Step 2 not done on this PC |
| `ImportError: ... adaptiveSFT` | the `adaptiveSFT` folder is not next to `Visual_AudioWM` |
| the fit takes > 10 min | nutpie missing (falls back to pure Python) → Step 2 |
| "calibration fell outside the tested range and was clipped" | the participant needs a bigger difference than the stimuli can show; note it, the run continues with the clipped value |

## Updating this folder

This repository is a snapshot of the run files of two upstream repositories (commits in `SOURCES.txt`):
`Visual_AudioWM` ← github.com/shadowcrow0/Visual_AudioWM (only the files the experiment needs),
`adaptiveSFT` ← github.com/shadowcrow0/adaptiveSFT (only the package). To refresh it, in a checkout of
Visual_AudioWM run `python make_run_bundle.py --repo <path to this folder>`, update `SOURCES.txt`, commit, push.
The `.bat` files and this README live only here. Design decisions and notes stay in the upstream repositories
(`Visual_AudioWM/DECISIONS.md`, `Visual_AudioWM/review/`).

## Step 6 — the GRT experiment (GRTv3_ada_EN.py)

The second experiment in the same folder: four colour+sound items per trial, a cue, a four-corner choice (`i o k l`).
Both dimensions are calibrated with two Psi staircases (`AGRT.py`), so **PyMC is not needed** — steps 1 and 3 are
enough; step 2 can be skipped if only this experiment runs. Sounds are one natural [bi] token mixed into
speech-shaped noise at the SNR the staircase asks for, written per trial into `data\<id>_<date>_snr\` (~130 MB per
session; delete after copying the csv, every wav can be rebuilt from the logged seed + dB).

Double-click **`6b_check_grt_audio.bat`** once per PC (mixes a few stimuli and checks the realised SNR), then
**`6_run_grt.bat`** per participant. It refuses to run without a headphone-like output device; pin one with
`1b_set_audio.bat` first. `6_run_grt.bat --pilot` opens a window instead of fullscreen. Session length ~75–90 min:
72 + 72 calibration trials (each a full memory trial), 15 practice with feedback, 576 main trials in 4 blocks.

Linux: `Visual_AudioWM\RUN_GRTv3_ON_LINUX.md`.
