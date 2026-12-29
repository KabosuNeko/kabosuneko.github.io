# firefox was mostly fine without me
2026-07-15, updated 2026, computers
i put everyone's firefox tweaks in one file. it got worse with every line.

if you read about firefox for long enough, you end up at a user.js: one big file of settings that somebody else figured out for you. everyone talks about [arkenfox](https://github.com/arkenfox/user.js), [Betterfox](https://github.com/yokoffing/Betterfox) and [Narsil's](https://codeberg.org/Narsil/user.js). then i moved to CachyOS, and found out it has [its own](https://github.com/CachyOS/CachyOS-PKGBUILDS/tree/master/cachyos-firefox-settings) too.

four files, all made by people who know more than me. so i did the obvious thing.

i merged them.

## all of them, at once

that was the first [YuzuFox](https://github.com/KabosuNeko/YuzuFox): 845 lines, 315 settings. i went back and compared it with those four configs as they are today, and 311 of the settings are in at least one of them. 4 were mine, and one of my 4 made the screen tear when you scrolled.

and it kept getting worse. every firefox update meant going through the whole thing again, and i couldn't tell you which settings were dead, which ones firefox already did by itself, and which ones made it slower. one line turned off Pocket. mozilla had [shut Pocket down](https://support.mozilla.org/en-US/kb/future-of-pocket) a year earlier.

one of them wasn't funny. i had also copied the part that turns off Safe Browsing, the thing that warns you about phishing and malware, and i published it like that for almost four weeks. if you share a config, [other people live in it](/blog/trust/).

## so i measured it

some of the "faster" settings were slower on my laptop:

- no disk cache: after a restart, a test page took 389 ms instead of 121.
- a huge canvas cache: drawing images was three times slower than with a smaller one.
- compiling javascript earlier: about 7% lower in the benchmark.

those three came from the CachyOS file. maybe they make sense on a stronger machine than mine. some of the others in there are just old.

arkenfox and Narsil's have a different problem, which is that they're good at something i don't need. they're strict. arkenfox [tells you](https://github.com/arkenfox/user.js) that things will break. for my everyday browser, that's too much.

## starting over

so i threw it all out and started again, for my laptop, with my own tests. at one point there were 4 settings left. (an hour later there were 47. soft scrolling was back, along with other things i just like.)

now there are 40, and [each one has its reason written down](https://github.com/KabosuNeko/YuzuFox/blob/main/TIPS.md#why-these-preferences). for 27 of them the reason is "taste".

what you get is firefox without the ads, the telemetry and the AI, with uBlock Origin already in it. in the benchmark it scores the same as normal firefox with uBlock Origin. it isn't faster. it just stopped being slower.

and it's the best version so far. i like it a lot more than the one with 315.

## be boring, again

here's what i know now: most of firefox's defaults were already the best option. the harder i tried, the worse it got, in almost every way. slower, harder to maintain, and for a few weeks less safe.

i [said the same thing](/blog/please-track-me/) about privacy, and it still took me one more project to notice that it works for settings too.

so if your firefox is fine, maybe leave it alone. and if you find a user.js with 300 lines in it, don't merge it with three others.

i did all this work to make my browser more special, and what i got is a more boring me.

it loads pages. it's great.
