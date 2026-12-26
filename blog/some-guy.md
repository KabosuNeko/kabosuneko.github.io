# the internet runs on some guy
2025-09-15, updated 2026
or some girl. somebody with a normal job who fixes it on sundays, anyway.

you'd think the internet is held up by giant companies with giant buildings. and it is, sort of. but if you look at what the giant companies are standing on, at the very bottom there's often one person, and they're tired.

## eleven lines

in march 2016, a programmer got into an argument about a name and [deleted all their packages](https://en.wikipedia.org/wiki/Npm_left-pad_incident) from npm, the place where javascript people get their parts.

one of them was called left-pad. it adds spaces to the left side of some text. that's all it does. it's eleven lines long.

thousands of projects stopped building. facebook, netflix, paypal and spotify all had it somewhere in their pile. after two hours, npm put it back by hand.

eleven lines! adding spaces! nobody had ever thought about it, because it had always been there.

## the nice helper

that one is funny. this one isn't.

xz is a small program that compresses files, and it's on almost every linux computer. for years it was looked after by one person, in their free time.

in 2022, strangers started writing to the mailing list. why is this so slow? why don't you give the project to somebody else? the maintainer [answered](https://www.mail-archive.com/xz-devel@tukaani.org/msg00567.html) that they weren't doing well, and that people should keep in mind this is "an unpaid hobby project".

the strangers kept pushing. luckily there was also a nice helper, who had been sending in good work for months. the helper got more and more responsibility, and finally the keys.

in 2024 the helper [put a back door in it](https://research.swtch.com/xz-timeline). the angry strangers were probably fake accounts, there to wear one tired person down.

it was caught because a developer noticed that logging in took [half a second longer](https://www.openwall.com/lists/oss-security/2024/03/29/4) than it should, and got annoyed enough to look.

so one volunteer was the way in, and one annoyed person was the alarm. that was the whole security system.

## i'm a very small some guy

nothing important runs on my projects. the internet will be fine without me. but i put my stuff online for free too, so i get a tiny version of this.

a lot of people have said thank you. really a lot, and it's the best part.

and then there are the others. they don't report a problem, they just swear at me. most of the time it wasn't even my bug, it was something they did themselves. i still don't understand how that works. you got a free thing, you broke it, and now you're yelling at the person who gave it to you?

if it's my bug, tell me. i want to know. "it crashes when i do this" is great. "this is garbage" doesn't have a line number.

## what you can do about it

small things:

- when you report a bug, write it like you'd say it to their face.
- if they're slow, they're slow. they have dishes to wash.
- if you have a little money, send a little money. if your *company* uses it, make the company send it.
- say thanks. it takes ten seconds, and i promise they remember it.

and if you're ever about to type "is this project dead?", remember who else was asking that.
