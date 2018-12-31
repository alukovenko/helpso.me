+++
draft = false
date = "2018-12-31T16:52:17+00:00"
tags = [ "BOINC", "docker", "world community grid", "howto" ]
categories = [ "misc" ]
title = "Howto: become a part of World Community Grid"
+++

[BOINC](https://boinc.berkeley.edu/) is an open-source platform for building computing grids, and it allows to combine the power of computers connected to the network for solving complex scientific problem. Among other projects, there is [World Community Grid](https://www.worldcommunitygrid.org/) network backed by [IBM](https://www.ibm.com/ibm/responsibility/), and it contains a number of curated projects, such as:

 * [Microbiome Immunity Project](https://www.worldcommunitygrid.org/about_us/viewNewsArticle.do?articleId=533)
 * [Help Stop TB](https://www.worldcommunitygrid.org/research/hst1/overview.do)
 * [Mapping Cancer Markers](https://www.worldcommunitygrid.org/research/mcm1/overview.do)

If you have a desktop or a server that can spare some CPU or GPU, you can become a part of this grid, and participate in fighting these diseases. Theoretically, you can even use laptop or phone/tablet, but it is not something that I could recommend: first, power efficiency of CPUs in those devices is not great, and the ratio of contribution to energy consumption is far from what can be achieved by a "normal" CPU; and second - normally laptops or phones are not designed for running at full speed 24/7 (there were reports of popcorned CPUs and bulged phone batteries caused by overheating).

You are free to decide which project you are going to support, and if you wish - you can support several projects at once. The software takes care of the task prioritisation, but it also allows fine-tuning how much resources you are willing to dedicate to the Grid. By default "Grid" tasks have low priority, and should not visibly affect performance of other tasks your computer is working on.

BOINC software has two separate parts: _client_ that does computations for the grid and _manager_ that allows to configure _client_. They don't have to run on the same host, and in fact _manager_ part is only necessary for configuring the _client_ part - it does not have to run all the time. In my setup, for instance, I have _client_ running on my dedicated host in a datacenter, and my _manager_ is installed on my laptop.

Here is a short howto that should work on pretty much any modern Linux distribution:

1. [Register](https://join.worldcommunitygrid.org?recruiterId=1080465&teamId=H1XK5G5NLB2) on World Community Grid website
2. Optional: join [our team](https://www.worldcommunitygrid.org/team/viewTeamInfo.do?teamId=H1XK5G5NLB2), so we stay in touch
3. Install [Docker CE](https://docs.docker.com/install/)
4. Start BOINC on your dedicated host (replace MY_GUI_PASSWORD with _your_ random password):

```
docker run -d --restart=always \
  --name boinc \
  --net=host \
  -v /opt/appdata/boinc:/var/lib/boinc \
  -e BOINC_GUI_RPC_PASSWORD="MY_GUI_PASSWORD" \
  -e BOINC_REMOTE_HOST="127.0.0.1" \
  boinc/client
```

At this point BOINC client runs, but is not configured, and does not do much. To configure it you will need to install BOINC manager. It does not have to be installed on the same host as the client:


```
apt install -y boinc-manager  # Debian GUI
apt install -y boinctui  # Debian text-only
yum install -y boinc-manager  # Fedora
```
Optional step - if you run _client_ on a different host, you will need to forward ports for establishing connection between manager and client:

```
ssh -L 31416:127.0.0.1:31416 user@example.com
```

Now you are ready to start crunching numbers:

 * Use your *GUI password* from step 4 to connect to the client
 * Use your *login* and *password* from step 1 to configure your client. At this step you will be able to decide which projects to contribute to, and how much resources to use.

Thank you for being awesome and helping scientists fight diseases!
