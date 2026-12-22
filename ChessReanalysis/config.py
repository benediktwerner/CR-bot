import json
import os


def __load_config():
    with open("config.base.json") as f:
        config = json.load(f)

    try:
        with open("config.json") as f:
            config.update(json.load(f))
    except Exception:
        pass

    engine = config["engine"]
    env = os.environ
    if env.get("CR_ENGINE_PATH"):
        engine["path"] = env["CR_ENGINE_PATH"]
    if env.get("CR_ENGINE_NODES"):
        engine["nodes"] = int(env["CR_ENGINE_NODES"])
    if env.get("CR_ENGINE_PARALLELISM"):
        engine["parallelism"] = int(env["CR_ENGINE_PARALLELISM"])
    if env.get("CR_ENGINE_HASH"):
        engine["options"]["Hash"] = int(env["CR_ENGINE_HASH"])
    if env.get("CR_ENGINE_THREADS"):
        engine["options"]["Threads"] = int(env["CR_ENGINE_THREADS"])

    return config


config = __load_config()
data_dir = os.environ.get("CR_DATA_DIR", ".")
