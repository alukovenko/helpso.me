+++
categories = ["linux", "howto"]
date = "2016-08-07T14:05:51+02:00"
draft = false
tags = ["OpenVPN", "network", "howto"]
title = "Howto: make OpenVPN ignore default routing"

+++

You are using OpenVPN for accessing single resource on the remote network, and you do not want all of your traffic to be routed through VPN. To achieve this, add the following directives into OpenVPN client config:

```
route-nopull
route 192.168.2.0 255.255.255.0
```

In this example I am routing only 192.168.2.0/24 through VPN, and everything else will use my _normal_ routes.

