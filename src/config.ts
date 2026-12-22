import { readFileSync } from 'fs';

interface Config {
  zulip: {
    stream: string;
  };
  mod_token?: string;
  python_bin: string;
}

const env = process.env;

export const config: Config = JSON.parse(readFileSync('config.base.json', 'utf-8'));
try {
  Object.assign(config, JSON.parse(readFileSync('config.json', 'utf-8')));
} catch {}
if (env.CR_ZULIP_STREAM) config.zulip.stream = env.CR_ZULIP_STREAM;
if (env.CR_LICHESS_TOKEN) config.mod_token = env.CR_LICHESS_TOKEN;
if (env.CR_PYTHON_BIN) config.python_bin = env.CR_PYTHON_BIN;

export const dataDir = env.CR_DATA_DIR ?? '.';

export const zulipCredentials =
  env.CR_ZULIP_EMAIL && env.CR_ZULIP_API_KEY && env.CR_ZULIP_SITE
    ? { username: env.CR_ZULIP_EMAIL, apiKey: env.CR_ZULIP_API_KEY, realm: env.CR_ZULIP_SITE }
    : undefined;
