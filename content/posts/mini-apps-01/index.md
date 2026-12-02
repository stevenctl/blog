---
title: "small localfirst stuff"
date: 2026-05-31
type: tech
tags: ["random"]
---

# building random small things

In building [Bookchoy](https://bookchoy.app), I really didn't want or feel the
need for every interaction to involve a network round trip. Everything goes to
local fileystem or a local SQLLite and get synced asynchrnously to a remote
Postgres or object storage.

At this point we all know that AI lets us build whatever we want when we want it.
It's especially nice when I have small things I want for myseelf and I wouldn't have
otherwise spent the time bootstrapping and polishing them to the point that they're
daily-drivable.

# what I made

* File based TODO/kanban board, each item is a MD file with frontmatter and each column is a directory.
* RSS reader with a localstorage based store for tracking what I read or bookmarked.
* Neovim plugin for doing Chinese-English dictionary lookups using LSP hover

Try them out yourself:

https://stevenctl.github.io/mini-apps/
https://github.com/stevenctl/bookchoy.nvim

or

```bash
# git clone git@github.com:stevenctl/mini-apps
git clone https://github.com/stevenctl/mini-apps
# try opening $pwd/index.html in your browser
# or for some apps, you need to run a webserver:
python -m http.server 9999
# then open http://localhost:9999 in your browser
```
