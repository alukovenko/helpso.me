+++
categories = ["howto", "fix", "ubuntu"]
date = "2016-07-17T11:52:20+02:00"
draft = false
tags = ["Ubuntu", "bluetooth", "fix", "a2dp"]
title = "Howto: make bluetooth device to always connect in A2DP mode"

+++

Recently I got a very nice bluetooth speaker from [Bose](https://www.bose.com/en_us/products/speakers/wireless_speakers/soundlink_mini_ii.html). When I paired it with my smartphone, the sound quality was much better than when paired with my laptop. It turns out, my laptop was for some reason picking [HSP/HFP profile](https://en.wikipedia.org/wiki/List_of_Bluetooth_profiles#Headset_Profile_.28HSP.29) instead of more advanced [A2DP](https://en.wikipedia.org/wiki/List_of_Bluetooth_profiles#Advanced_Audio_Distribution_Profile_.28A2DP.29).

I changed this setting, but after each reconnect it was disregarded.

The simplest fix is to make Ubuntu ignore HSP by adding this line to **[General]** section of  */etc/bluetooth/audio.conf*:

```
Disable=Headset
```

and then restart *bluetoothd*

```bash
service bluetooth restart
```
