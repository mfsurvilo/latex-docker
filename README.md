# latex-docker

Build a LaTeX project in a TeX Live container. Needs Docker and `make`.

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
