# one boring evening
2025-03-08, updated 2026, privacy
that's about all the security and privacy a normal person needs.

i keep telling people to [be boring](/blog/please-track-me/) and [do security first](/blog/very-private/). fair question: ok, but with what? so here's a list. take one thing from each line. (yes, i also wrote [a post](/blog/top-five/) making fun of lists. this one is short.)

## do this shit first

**a password manager**, with a different password for every site:

- [Bitwarden](https://bitwarden.com/help/password-manager-plans/): the easy answer. free, with unlimited logins on any device. it's the one i use.
- [Proton Pass](https://proton.me/pass/pricing): also free with unlimited logins, plus 10 email aliases.
- [KeePassXC](https://keepassxc.org/): no cloud, just a file on your computer. the backups are your job.

**two-factor codes**, starting with your email:

- [Ente Auth](https://ente.com/auth/): phone and desktop, with encrypted backups. mine.
- [Aegis](https://getaegis.app/): android only, simple, open source.
- [2FAS](https://2fas.com/): android and iphone, no account needed.

then save the recovery codes somewhere that isn't your phone, and put your email into [Have I Been Pwned](https://haveibeenpwned.com/). whatever shows up there gets a new password first.

**updates**: turn on automatic ones for your phone, your computer and your browser. then actually restart.

**a backup** of the things you'd cry about, like your photos. one copy on a drive you unplug afterwards is a good start.

## pick a browser

for every day there are two good answers, firefox and Brave. both are fine for privacy. for security Brave is ahead, more on that below. the rest is taste.

**firefox, if you want to make it yours.** you can bend almost everything, it's not built on google's engine, and uBlock Origin [works best](https://github.com/gorhill/uBlock/wiki/uBlock-Origin-works-best-on-Firefox) there.

the bad part: it needs a bit of cleaning first, because [telemetry and sponsored stuff](https://www.mozilla.org/en-US/privacy/firefox/) come turned on, and so do some AI features. and sometimes a site only cares about chrome.

**Brave, if you want it to just work.** it feels like chrome, and it [blocks ads and trackers](https://brave.com/shields/) before you touch anything.

the bad part: it comes with a crypto wallet, a rewards program and its own AI, so there's some cleaning here too. there's less to customize, and it still depends on google's engine. and in 2020 it got caught [adding its own affiliate code](https://www.theverge.com/2020/6/8/21283769/brave-browser-affiliate-links-crypto-privacy-ceo-apology) to a crypto link people typed. they said sorry and fixed it. i still remember.

one place where it's not only taste: Brave has the [stronger sandbox](https://grapheneos.org/usage#web-browsing), on android and on desktop too, especially on linux. if security is what you care about most, that's your tiebreaker.

i'm on firefox. i like changing things. (if you want firefox already cleaned by somebody else, that's [LibreWolf](https://librewolf.net/), but it turns off Safe Browsing, the thing that warns you about phishing and malware.)

## then add almost nothing

**extensions:** on firefox, [uBlock Origin](https://ublockorigin.com/) with the default lists. on Brave, nothing, the blocker is already in there. [that's enough](/blog/name-tag/).

**search**, whichever annoys you least:

- [DuckDuckGo](https://duckduckgo.com/), [Brave Search](https://search.brave.com/) or [Startpage](https://www.startpage.com/): free.
- [Kagi](https://kagi.com/pricing): no ads, because you pay for it. 100 free searches to try.

**dns**, for the ads and trackers inside apps, where uBlock can't reach:

- [NextDNS](https://nextdns.io/pricing): you choose what gets blocked. free up to 300,000 lookups a month.
- [AdGuard DNS](https://adguard-dns.io/en/public-dns.html): set it once and forget it.
- [Quad9](https://quad9.net/): blocks malicious sites, not ads.

**email aliases**, if you're tired of giving everyone your real address: [SimpleLogin](https://simplelogin.io/pricing/), 10 for free.

now close the settings. you're done. go outside.
