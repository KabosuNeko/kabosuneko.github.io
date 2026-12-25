# your extensions are a name tag
2024-10-20, updated 2026
one privacy extension helps you. a whole collection introduces you.

i already wrote about [trying too hard](/blog/please-track-me/) to be private. extensions deserve their own post, because they're the easiest way to do it. one click, one more shield icon, and you feel safer.

## how a website sees them

a website can't just ask for your list of extensions. it can knock, though. many extensions have files that any page is allowed to load, so the page tries to load them. if one loads, the extension is there.

a [2018 study](https://arxiv.org/abs/1808.07359) tried this on real visitors to their site, looking for almost 17,000 chrome extensions. among people who had at least one they could detect, 54.86% had a combination nobody else in the study had.

that's more than half, from extensions alone. no screen size, no fonts, no cookies. (these were people who clicked a button to get tested, so probably a nerdier crowd than average. my crowd.)

firefox fixes this by giving each extension a random id, so a page doesn't know which door to knock on. very clever. then a [2019 study](https://www.cse.chalmers.se/~andrei/ndss19.pdf) pointed out that if an extension leaks that id by putting something on the page, the site now has a random number that belongs to you and nobody else.

you got a name tag with a serial number.

## so delete everything?

no, and this is the part people leave out.

the same 2018 study looked at four privacy extensions: AdBlock, Disconnect, Ghostery and Privacy Badger. leave those four out of the count, and about 49% of people were unique. put them back in, and it's about 55%. so yes, they make you easier to recognize. a bit.

they also got rid of most third-party cookies, and with nothing installed there were about 67 of those per site. so the researchers concluded that privacy extensions do more good than harm, and that a single good blocker is a fair trade.

one. they didn't say eleven. stacking them didn't even always help: Disconnect and Ghostery together let more cookies through than Ghostery alone, and the researchers couldn't explain why.

arkenfox, a very serious firefox config, has [a page](https://github.com/arkenfox/user.js/wiki/4.1-Extensions) of extensions you don't need.

even LibreWolf, a browser made for privacy people, [says](https://librewolf.net/docs/faq/) in its own FAQ not to install too many add-ons, because each one can be a security hole and can make you stand out.

## what i have now

for privacy: uBlock Origin, with the default lists.

that's the list.
