# Jarvis — Local-First AI Assistant

Sab files ab seedha **`c:\Python\AI`** mein hain (offline Hindi / English / Hinglish assistant).

## Project layout

```
c:\Python\AI\
├── .venv/            # Python virtualenv
├── config/           # default.yaml, logging.yaml
├── data/             # memory.db, piper voices
├── logs/             # rotating logs
├── scripts/          # mic_check, download_piper_voice
├── src/jarvis/       # application code
├── tests/
├── run.ps1
├── pyproject.toml
└── requirements.txt
```

## Install

```powershell
cd c:\Python\AI
.\.venv\Scripts\Activate.ps1
pip install -e ".[dev,voice]"
```

## Run

```powershell
cd c:\Python\AI
python -m jarvis --gui        # desktop chat window (recommended)
python -m jarvis              # text
python -m jarvis --voice      # speak + listen
python -m jarvis --speak      # type + hear replies
.\run.ps1 -Voice
```

### GUI

Modern dark chat window (pure Tkinter, no extra installs):

- Double-click **`run_gui.bat`**, or run `python -m jarvis --gui`
- Type or click a suggestion chip; **🎙 Mic** for voice input, **🔊 Speak** to hear replies
- Each reply shows the detected intent + confidence

## Voice tips

- Listen: **SpeechRecognition** (Google) — internet chahiye; Hindi/English: `en-IN` / `hi-IN`
- Mic test: `python scripts\mic_check.py`
- Girl voice sample: `python -m jarvis --test-voice`
- Piper voice: `python scripts\download_piper_voice.py --voice amy`
- Run voice: `.\run.bat --voice` (venv python use kare)

## Tests

```powershell
pytest -q
```
