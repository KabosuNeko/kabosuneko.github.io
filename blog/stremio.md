# the piracy app with no piracy in it
2026-03-12, updated 2026, owning
it might be the best streaming app there is, and technically it did nothing wrong.

the app is called [Stremio](https://www.stremio.com/). you've maybe seen it: movie posters, a search bar, you press play, it plays. it looks like netflix, except it doesn't care which company owns the movie.

so it's a piracy app. right?

well. install it, open it, and look for the piracy. there isn't any.

## the empty box

out of the box, Stremio is a catalog and a player. it knows that a movie exists, who's in it and where it's streaming. it does not have the movie. it's a really pretty tv guide.

everything else comes from addons. some are official and already there. the rest are made by strangers, and [the terms](https://www.stremio.com/tos) are very careful about them: "developed by independent third-party developers", and you must install them yourself.

guess which ones people install.

## nobody has the movie

here's the part i really like, just as a piece of design.

in most apps, a plugin is code that runs inside the app. in Stremio, an addon is [basically a website](https://stremio.github.io/stremio-addon-guide/basics). the app asks it "do you have anything for this movie?", and it answers with a bit of text. that text isn't the movie either. it's an address, like a link or the id of a torrent.

so let's look for the pirate:

- **the app** doesn't have the movie. it only plays what it's told to.
- **the addon** doesn't have the movie. it only knows an address.
- **the address** leads to a crowd of strangers, each with a piece of it.
- **you** pressed play.

everybody in the room is pointing at somebody else. it's beautiful.

compare that with Popcorn Time, which came before it. same idea, same nice posters, but the torrents were the whole app. there was one thing to point at, so people pointed at it.

with Stremio, if an addon dies, the app doesn't even notice. somebody makes another one. the guide for making them is public, and an addon can be small enough to be a few text files.

(it's good engineering even if you forget about the movies. addons usually don't run on your computer, so a bad one has a harder time doing anything to it. not impossible: in 2017 researchers found a way in [through subtitles](https://research.checkpoint.com/2017/hacked-in-translation/), and it got fixed. still, the thing that confuses the lawyers also keeps most of the strangers' code away from your files.)

## did it work?

mostly. around new year 2026 it [disappeared from google play](https://en.wikipedia.org/wiki/Stremio#Availability), and the light version on apple's store, the one that couldn't even play torrents, got removed too. a couple of weeks later it was [back on google play](https://troypoint.com/stremio-returns-to-google-play-removed-from-amazon-apple-app-stores/). its website says it has more than 30 million users.

but clever isn't the same as legal. splitting the thing into pieces makes it hard to say *who* is responsible, and [people who study this](https://vu.edu.au/about-vu/news-events/news/apps-such-as-stremio-let-you-stream-for-free-how-do-they-work-and-are-they-legal) say the same: the app isn't illegal by itself, but watching a pirated movie through it with torrents generally is. (they're talking about australia. look up your own country.) look at the list again. everyone on it has a good excuse except the last one. (and with a torrent, that crowd of strangers can see your ip address.)

and the people who made the movie still don't get paid. good architecture doesn't fix that.

## the embarrassing part

the best streaming app shouldn't be this one. netflix has the money, the movies and thousands of engineers. and what people want isn't complicated: one search bar, everything in it, press play.

nobody can sell that, because every company wants to be the one with the app. so it got made at [a small company in bulgaria](https://en.wikipedia.org/wiki/Stremio#Development_and_release), as an empty box, by people who would really prefer not to know what you put in it.

i've said it before: [piracy is a complaint](/blog/owning/). this one just has really good UI.
