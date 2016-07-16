+++
categories = ["fix", "linux", "openvpn"]
date = "2016-07-16T12:19:45+02:00"
draft = false
tags = ["openvpn", "fix", "dns"]
title = "OpenVPN fails to register remote DNS server"

+++

You are starting your [OpenVPN](https://openvpn.net/) client and constantly getting an error message:

```
openvpn --config myconfig.ovpn

openvpn Unrecognized option or missing parameter(s) in [PUSH-OPTIONS]:23: register-dns (2.3.2)
```

Also, remote DNS server is not registered in your */etc/resolv.conf*.

To fix this:

* add these lines to your OpenVPN config (*myconfig.ovpn*):

```
up /etc/openvpn/update-resolv-conf                                                                                                                                     
down /etc/openvpn/update-resolv-conf
```

* add *--script-security 2*  as a parameter to OpenVPN:

```
openvpn --config myconfig.ovpn --script-security 2
```
