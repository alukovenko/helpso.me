REQUIREMENTS
------------

* hugo
* ![](git@github.com:alukovenko/angels-ladder.git)

```bash
wget --quiet https://github.com/spf13/hugo/releases/download/v0.15/hugo_0.15_amd64.deb && dpkg --install hugo_0.15_amd64.deb

curl -sL https://deb.nodesource.com/setup_4.x | sudo -E bash -
sudo apt-get install -y nodejs
sudo npm install -g less
```

```
hugo new post content/POST.md
```
