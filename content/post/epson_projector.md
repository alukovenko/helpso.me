+++
categories = ["diy", "sewing" "howto"]
date = "2025-10-08T20:00:00+01:00"
draft = false
tags = ["diy", "sewing", "howto", "epson"]
title = "HOWTO: using Epson BrightLink series for movies and sewing patterns"

+++

I recently got into sewing (mostly clothes, but also toolbags or tailoring), but let's not go into that for now. Sewing is something that the humanity has been doing for thousands of years, what else is new, and what can make it any different?Apparently, there is something.

As of years back, most of the sewing patterns were distributed as large pieces of paper with (if you are lucky) multiple sizes. The process involved carefully lying the original pattern, and painstakingly copying it onto transparent paper by drawing lines over your preferred size. Then you would cut out the transparent paper pieces, and copy them onto crafting (more dense) paper, and cut that out again. Only then you would pin those cut-outs to fabric, cut the pieces, and go own with sewing your designs. Lots of paper, time spent copying and cutting, and any mistake would mean you are back to square one.

The years of progress improved that even so slightly, and these days the same sewing patterns are distributed as a pdf file to be printed, carefully assembled by taping pages into one giant page, and - you guessed it - going through this transparent paper and crafting paper process again. Bo-ring.

When I started looking into that, it really felt that the process can be improved somehow, it is 2025 anyway, right? Apparently, in the recent years there is a new method of getting the same thing done, using Ultra-Short-Throw projectors.

Basically, one would purchase a decommissioned office projector (normally good ones would cost several thousands as new, but would go for less than a hundred after getting decommissioned from the office job), making sure it has this very important Ultra-Short-Throw feature - meaning that it can project an image at a very short distance. Then one would get an amazing free and open-source [Pattern Projector web app](https://www.patternprojector.com/) and use it for projecting the same PDF right onto the fabric. No paper, no waste.

So, I did exactly that - after purchasing second-hand Epson EB-1400Wi which was several years old, but had barely few hundreds of hours on its bulb, I excitedly got to use it for sewing (and also watching movies, because why not?)

Here is the rub. Those projectors were created for being interactive, where a teacher would project and also draw on the whiteboard using special "markers" in a so-called "Whiteboard / Annotation Mode", where any image, including ones coming from HDMI input, would also have toolbars for changing colors or line thickness for the markers. In the default configuration, these toolbars will remain on the screen all the time, which is not at all useful during projecting a sewing pattern or a movie. It took me quite some time to figure how to get rid of them, and the menu system is notoriously difficult to comprehend, which lead to writing this howto.

Now, here is the actual _howto_ part:

- If you want to use it for sewing, start with resetting to avoid keystone correction or any other optical correction - go to the last item in "Menu" and do "Reset all"
- For disabling pen toolbars: "Menu" -> "Extended" -> "Easy Interactive Function", then navigate to "General Section" item "Pen Mode" and set it to "PC Interactive". This will permanently get rid of any extra interactive toolbars in "HDMI Input" mode.
- For getting into projecting upwards, it is "Menu" -> "Extended" -> "Projection". Set it to "Front" for watching movies when projector sits in front of the screen, or in "Front/Upside down" for sewing.

Another hint is that for HDMI input you actually don't have to use a long cable running to PC. Instead, you can get a Miracast dongle (mine is [AIMIBO 4K Miracast Dongle](https://www.amazon.co.uk/dp/B0FGX5PBK2) from Amazon.co.uk), plug it into HDMI on the projector, while powering from one of the USB sockets (there are two, but only one of them provides sufficient power), and connect from your phone/tablet/laptop using Miracast. For my tablet and phone on Android, Miracast support comes built-in, and for laptop I am using gnome-network-displays package. One more tip - when casting a movie, there is always a lag between audio and video streams, which can be fixed by adding a delay in VLC player. I find values between -200..-400 ms to work best in most cases.
