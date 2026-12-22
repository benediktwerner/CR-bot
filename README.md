## Requirements

- Node (v14+ should work)
- Python 3.13

## Setup

1. Install Node dependencies: `npm install`
2. *Optional:* Create a virtual env: `python3 -m venv cr_env` and activate it `source cr_env/bin/activate`
3. Install Python dependencies: `pip install -r requirements.txt`
4. Create a zulip bot, download the `zuliprc` file, and but it in the base directory.
5. Copy `config.base.json` to `config.json` and adjust config values as needed.
    - Set `zulip.stream` to the stream where the bot should respond to queries.
    - If you didn't create a venv or named it differently, set `python_bin` to the Python binary to run CR with (`python3` to use the system Python, `path/to/venv/bin/Python` for a venv)
    - Set `engine.path` to the path where the Stockfish binary is located

## Run

- `npm run dev` for dev. Will watch for changes and restart.
- `npm run build` to build prod dist
- `npm start` to run (after build)
- Or use `CR-bot.service` with systemd
- Or build the container image: `docker build -t cr-bot .` (Stockfish 7, override with `--build-arg STOCKFISH_VERSION=sf_8`). It runs as UID 10001 and writes only to `/data` and `/tmp`.

## Environment variables

These override `config.json`; the container image is configured with them.

| Variable | Overrides |
| --- | --- |
| `CR_ZULIP_EMAIL`, `CR_ZULIP_API_KEY`, `CR_ZULIP_SITE` | `zuliprc` (only overridden when all three are set) |
| `CR_ZULIP_STREAM` | `zulip.stream` |
| `CR_LICHESS_TOKEN` | `mod_token` |
| `CR_PYTHON_BIN` | `python_bin` |
| `CR_ENGINE_PATH` | `engine.path` |
| `CR_ENGINE_NODES` | `engine.nodes` |
| `CR_ENGINE_PARALLELISM` | `engine.parallelism` |
| `CR_ENGINE_HASH` | `engine.options.Hash` |
| `CR_ENGINE_THREADS` | `engine.options.Threads` |
| `CR_DATA_DIR` | directory holding `db/`, `pgn/` and `reports/` (default: working directory) |
