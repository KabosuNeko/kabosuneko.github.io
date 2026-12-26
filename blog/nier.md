# somebody just wanted to play nier
2025-09-16, updated 2026, computers
and that's a big part of why your windows games run on linux.

here's something that shouldn't work. you take a game made for windows, you press play on linux, and it plays. nobody ported it. the people who made it may not even know you're doing this.

it works because there's a translator in the middle, and the translator exists because of one fan and one game.

## the translator

a game doesn't talk to your graphics card directly. it says something like "draw me a cube", in a language both sides agreed on. on windows that language is usually DirectX. linux doesn't speak it. linux speaks Vulkan.

so somebody has to sit between them and translate every "draw me a cube", thousands of times a second, without the game noticing.

there already was a translator. it was just slow.

## the fan

in 2017 Philip Rebohle had finished university, was looking for a first job, and wanted to play NieR: Automata. on windows a graphics driver bug got in the way. on linux the old translator wasn't fast enough.

a normal person plays something else. Rebohle [wrote a new translator](https://en.wikipedia.org/wiki/DXVK).

it's called DXVK. in january 2018 the news got around that it could run NieR, and then Valve, the company behind steam, [got in touch](https://www.gamingonlinux.com/2018/09/an-interview-with-the-developer-of-dxvk-part-of-what-makes-valves-steam-play-tick/) and offered to pay for it as a full-time job.

today it's part of Proton, the thing that runs windows games on linux and on the steam deck. people use it to play all kinds of games, and it started with one person who wanted to play one.

(best cover letter in history, by the way.)

## me, enjoying the results

NieR: Automata is one of my favorite games, and i play it on linux. so i'm using the thing for exactly what it was built for.

the one that really surprised me is Arknights: Endfield. it has an anti-cheat, and it was never made for linux. that's usually where the story ends. but it runs.

that one isn't magic either. it's [more volunteers](https://steamdeckhq.com/news/ge-proton-11-10-update-arknights-endfield/), fixing the translator again every time something breaks. it's not official, so it could stop working on any tuesday. for now, it runs.

## so

i wrote about [how the internet runs on some guy](/blog/some-guy/), and that one was a bit sad. this is the happy version. somebody had a small, selfish, very reasonable wish, fixed it properly, and then left the door open for everybody else.

if there's something you want and nobody is making it, that's allowed to be your whole reason.

and play NieR. when the credits roll, you're not done.
