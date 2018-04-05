+++
categories = ["linux"]
date = "2016-03-23T19:30:17+01:00"
draft = false
tags = ["linux", "workarounds", "memory"]
title = "add virtual memory for one-off task"

+++
Has it ever happened to you that you are lacking "just 4 more gigs of RAM" for running a memory-hungry process? You can add more swapspace without rebooting or changing volume size.<!--more-->
```bash
fallocate -l 4G /tmp/swap.tmp
mkswap /tmp/swap.tmp
sudo swapon /tmp/swap.tmp
```
and then remove when it is no longer needed:
```bash
sudo swapoff /tmp/swap.tmp
rm /tmp/swap.tmp
```

Using _dd_ is a more classical way of allocating a file, but _fallocate_ is just way, way faster (on my laptop it was 2 minutes versus 0.006 seconds).
