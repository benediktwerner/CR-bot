import { Narrow } from 'zulip-js';
import { config, zulipCredentials } from './config.js';
import { MsgHandler } from './handler.js';
import { sleep } from './utils.js';
import { Zulip } from './zulip.js';

(async () => {
  const zuliprc = process.argv.includes('--test') ? 'zuliprc_test' : 'zuliprc';
  const zulip = await Zulip.new(zulipCredentials ?? { zuliprc });

  const narrow: Narrow[] = [['stream', config.zulip.stream]];

  const handler = new MsgHandler(zulip);
  while (true) {
    try {
      await zulip.eventLoop(narrow, handler);
    } catch (e) {
      console.error('Error in eventLoop:');
      console.error(e);
    }
    await sleep(10_000);
  }
})();
