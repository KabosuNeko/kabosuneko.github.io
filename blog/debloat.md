# don't let a stranger clean your windows
2025-07-27, updated 2026
windows comes with junk. you can take it out yourself, it's not that heavy.

let's start with the part where everybody agrees. you buy a new laptop, you turn it on for the first time, and it's already full of things. an app you never asked for. a news feed. a suggestion to try another app. it's like moving into a new house and finding a salesman in the kitchen.

so you look up how to fix it, and the internet has an answer: a debloat script. one command, two clicks, all clean.

wait.

## what you're actually doing

you're taking a program from somebody you've never met and running it as administrator, so it can change whatever it wants in your system. all because you wanted fewer strangers in your computer.

at least one of these tools goes further. it asks you to tell your antivirus to ignore the whole C: drive first, because otherwise the antivirus complains. you can turn it back on later, they say.

the C: drive is the computer. microsoft has [a list of folders you should never do that to](https://learn.microsoft.com/en-us/defender-endpoint/common-exclusion-mistakes-microsoft-defender-antivirus), and C: is right there on it.

i'm not saying the tool is bad. i'm saying that "turn off the guard, then let me in" is also what a bad one would say.

## the boring way

most of what annoys people has a normal switch:

- **apps you don't want**: settings > apps > installed apps. [uninstall](https://support.microsoft.com/en-us/windows/uninstall-or-remove-apps-and-programs-in-windows-4b55f974-2cc6-2d2b-d092-5905080eaf98). a few are built in and won't leave.
- **suggestions and the advertising ID**: settings > privacy & security. they're under [general](https://support.microsoft.com/en-us/windows/general-privacy-settings-in-windows-7c7f6a09-cebd-5589-c376-7f505e5bf65a), or "recommendations & offers" on newer versions.
- **"tips" in your notifications**: settings > system > notifications, all the way at the bottom.
- **extra data for microsoft**: settings > privacy & security > diagnostics & feedback. turn off the optional part. it [can include](https://support.microsoft.com/en-us/windows/diagnostics-feedback-and-privacy-in-windows-28808a2b-a31b-dd73-dcd3-4559a5199319) the websites you visit.

it takes a while, and it's not fun. but when something acts weird next month, you'll know what you changed. after a script, all you know is that you clicked twice.

## to be fair

you can't switch off everything this way. microsoft still gets the "required" data, and a big update may bring some of the junk back. that's annoying, and it's microsoft's fault, not yours.

and some of the scripts are decent. [Win11Debloat](https://github.com/Raphire/Win11Debloat) is open source, lets you pick each change, and can undo most of them. its own page still says to use it at your own risk, and i like that. it's honest.

if you go that way: pick the changes yourself, make a restore point first, and leave your antivirus on. if it only works with the antivirus off, that's your answer.

(and please don't install a whole windows that somebody else already "cleaned" for you. you have no idea what they left in there.)

## one more thing

don't expect a faster computer. removing the weather app doesn't do much for an old hard drive. i've [said this before](/blog/ccleaner/), about a different broom.

you're doing it so the computer stops trying to sell you things. that's a good enough reason.
