# they fixed extensions and broke the best one
2025-07-24, updated 2026
manifest v3 made extensions safer. uBlock Origin paid for it.

manifest v3 is the current rulebook for chrome extensions: what they can do, and how. the internet mostly has one opinion about it, which is that google is evil and wants you to watch ads.

i have two opinions, and they don't like each other.

## the good part

an extension can see a scary amount of your browser, so stricter rules are a good idea. [security comes first](/blog/very-private/), i did say that.

the best new rule: an extension has to ship [all of its code](https://developer.chrome.com/docs/extensions/develop/migrate/improve-security) in the package. before, it could look innocent in the store and download the bad part later. even the EFF, who really don't like manifest v3, [say](https://www.eff.org/deeplinks/2021/12/googles-manifest-v3-still-hurts-privacy-security-innovation) google is right about this one.

and it does something. [researchers](https://arxiv.org/abs/2404.08310) took 517 malicious extensions and converted them to v3. only 154 still worked.

then they changed one more thing, and it was 290. so it's a better lock, not a wall.

## the sad part

the old uBlock Origin could look at every request and decide what to do with it, live. in v3, normal extensions [can't block that way](https://developer.chrome.com/docs/extensions/reference/api/webRequest) anymore. they give chrome a list of rules, and chrome does the blocking.

here's the part that annoys me: they can still *watch* the requests. the blocker lost its best tool, and a spy can keep looking.

chrome turned the old extensions off for everyone in 2025, and [removed the last ones](https://developer.chrome.com/docs/extensions/develop/migrate/mv2-deprecation-timeline) from its store in august 2026. what's left there is uBlock Origin Lite, by the same developer. it's good, but [it can't do everything](https://github.com/uBlockOrigin/uBOL-home/wiki/Frequently-asked-questions-(FAQ)): many filters don't fit the new rules, dynamic filtering is gone, and the lists only update when the whole extension does.

## ok, but how bad is it

less bad than i wanted it to be. [a study](https://arxiv.org/abs/2503.01000) compared four blockers in their old and new versions, uBlock included, and found no significant drop in blocking ads or trackers.

(it only looked at homepages, with default settings. it can't tell you about the weird site you visit at 2 a.m.)

Lite even wins at something: on chrome, it's ready the moment the browser opens, and the old one wasn't always.

so for most people, on most sites, Lite is fine. what you lose is the extra: the control, and the filters for sites that fight back. for privacy i still count that as a step down. i want my blocker to be stronger than the trackers, not just allowed to exist next to them.

## what i'd do

- **on chrome:** install uBlock Origin Lite. it's much better than nothing.
- **on Brave:** the built-in blocker [doesn't depend on any of this](https://brave.com/blog/brave-shields-manifest-v3/), and they still host the old uBlock Origin, for as long as they can.
- **on firefox:** nothing. mozilla [supports both](https://www.osnews.com/story/141805/mozilla-reaffirms-it-wont-remove-manifest-v2-support-from-firefox/), so the full version still works.

that last one is where i am. i like that i can change everything in firefox, but the main reason i use it, besides that, is uBlock Origin.

i can't prove google did this for the ads. but when an ad company makes the ad blocker weaker, by accident, for security, i'm allowed to make a face.

:(
