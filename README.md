# latex-docker

Build a LaTeX project in a TeX Live container.

## Install Docker

Ubuntu / Debian / Mint:

```bash
sudo apt install docker.io make git
sudo usermod -aG docker "$USER"
```

Log out and back in, then check it works:

```bash
docker run --rm hello-world
```

macOS and Windows: install [Docker Desktop](https://docs.docker.com/get-started/get-docker/).
On Windows, run the commands inside WSL.

The first build downloads the TeX Live image (about 2.6 GB). `make pull` does
that ahead of time.

## Add to a project

```bash
git submodule add https://github.com/mfsurvilo/latex-docker.git latex-docker
```

`Makefile`:

```make
MAIN = main
include latex-docker/latex.mk
```

`.latexmkrc` must send output to `build/`:

```perl
$out_dir = 'build';
```

Then `make pdf`. `make help` lists the other targets.

In GitHub Actions, check out with `submodules: true` and run `make pdf`.

## Update a project to the latest version

```bash
git submodule update --remote latex-docker
git commit -am "Update latex-docker"
```
