+++
categories = ["ubuntu", "compiz", "fix"]
date = "2016-04-03T17:10:27+02:00"
draft = false
tags = ["Ubuntu 14.04", "Google Chrome", "fix", "workaround", "youtube", "bug"]
title = "Google Chrome freezes graphic system in fullscreen mode"

+++

I was playing fullscreen [youtube](https://www.youtube.com/) video, and all of a sudden graphic system died: sound goes on, but system does not respond to keyboard and the image is frozen. Of course, quick fix is to switch to TTY with _Ctrl-Alt-F2_, log in, and issue:

```bash
sudo service lightdm restart
```

Fix, but not workaround. I want my fullscreen youtube back!

Turns out, it is a regression in a recent version of [Google Chrome](https://www.google.com/chrome/). It was a bug before version 40, and it seems to be re-introduced somewhere before _Version 49.0.2623.110 (64-bit)_. Switching _Hardware acceleration_ in Chrome would be one option, but not the best one. Better option is to work around this in Compiz:

```bash
UNREDIR=$(gsettings get org.compiz.composite:/org/compiz/profiles/unity/plugins/composite/ unredirect-match | \
  perl -pe "s/'\$/ \& !(class=^google-chrome)'/ unless (/\(class=\^google-chrome\)/)") \
  && gsettings set org.compiz.composite:/org/compiz/profiles/unity/plugins/composite/ unredirect-match "$UNREDIR" \
  && unset UNREDIR
```

