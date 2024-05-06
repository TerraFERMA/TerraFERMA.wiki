<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
[TerraFERMA Home](http://terraferma.github.io) | [Wiki Home](Home)

- [Git](#git)
  - [Main Branch](#main-branch)
  - [Bitbucket to Github](#bitbucket-to-github)
- [Testing](#testing)
- [Environment Modules](#environment-modules)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

This page contains instructions on commonly undertaken administrative tasks related to maintaining TerraFERMA on our (primarily
Ubuntu) systems.  Currently these mostly pertain to adding new tests to [buildbot](#buildbot) and managing commonly used
[environment modules](#environment-modules) as well as a few useful [git](#git) commands.

# Git

We primarily use git for our version control.  The [git home page](https://git-scm.com/) provides links to some excellent
documentation for using it.  Here we just cover some basic commands that come in useful occasionally.

## Main Branch

In May 2024 we transitioned from a `master` branch to a `main` branch while also making the latest 2019.1.0 version of FEniCS the
default.  If you cloned TerraFERMA before this you will want to switch over to the new branch structure.

The principal branch name changes include:
* `master-2019.1.0 -> main`
* `fenics-2019.1.0 -> 2019.1.0/fenics`
* `periodic-2019.1.0 -> 2019.1.0/periodic`
* `submesh-2019.1.0 -> 2019.1.0/submesh`
* `master-2019.1.0-systemssolvers -> 2019.1.0/main-systemssolvers`
* `fenics-2019.1.0-systemssolvers -> 2019.1.0/fenics-systemssolvers`
* `periodic-2019.1.0-systemssolvers -> 2019.1.0/periodic-systemssolvers`
* `master -> legacy/master`
* `dolfin-master -> legacy/dolfin-master`
* `vtkfile -> legacy/vtkfile`
* `submesh -> legacy/submesh`
* `periodic -> legacy/periodic`
* `mvc_parallel -> legacy/mvc_parallel`
* `meshfunctionassembler -> legacy/meshfunctionassembler`
* `master-systemssolvers -> legacy/master-systemssolvers`
* `dolfin-master-systemssolvers -> legacy/dolfin-master-systemssolvers`
* `vtkfile-systemssolvers -> legacy/vtkfile-systemssolvers`
* `submesh-systemssolvers -> legacy/submesh-systemssolvers`
* `periodic-systemssolvers -> legacy/periodic-systemssolvers`
* `mvc_parallel-systemssolvers -> legacy/mvc_parallel-systemssolvers`
* `meshfunctionassembler-systemssolvers -> legacy/meshfunctionassembler-systemssolvers`

## Bitbucket to Github

In July 2015 we transitioned the public TerraFERMA repository from [bitbucket](http://bitbucket.org) to [github](http://github.com) (though some of our dependencies repositories
remain on bitbucket as they themselves are forks and are therefore easier to maintain there).  If you cloned TerraFERMA before this you will want to switch over to github as we don't plan on maintaining
the TerraFERMA bitbucket mirror.  To do this you can simply reclone from the new repository location:

    git clone git@github.com:TerraFERMA/TerraFERMA.git

or, if you have local modifications you wish to preserve you can adjust the remote on your current clone using the command:

    git remote set-url origin git@github.com:TerraFERMA/TerraFERMA.git

This assumes that you cloned directly from bitbucket and hence have the standard `origin` remote.  Modify the command as necessary
if this isn't true.  After adjusting the remote url fetch or pull as normal:

    git fetch

or

    git pull

to get the latest changes from the new repository.

# Testing

In November 2021 we transitioned from using buildbot to automate testing to using Github actions.  See
the [`workflows`](https://github.com/TerraFERMA/TerraFERMA/tree/main/.github/workflows) directory for details.

# Environment Modules

Environment modules are very useful for running TerraFERMA as it depends on numerous environment variables.  To ease this we have a
[environment-modules repository](https://github.com/TerraFERMA/environment-modules) that contains examples of commonly used
environment modules on our systems.  Below we provide our typical usage instructions of these modules on Ubuntu machines.

Install the environment-modules package:

```
sudo apt-get install environment-modules
```

Add the following lines to /etc/bash.bashrc:

> ```
> #!bash
> 
> # enable environment modules
> if [ -f /usr/share/modules/init/bash ]; then
>     . /usr/share/modules/init/bash
> elif [ -f /usr/share/Modules/init/bash ]; then
>     . /usr/share/Modules/init/bash
> fi
> if [ "x$MODULESHOME" != "x" ]; then
>     module use --append /usr/local/share/environment-modules
> fi
> ```

to /etc/bash.bashrc, (optionally) using the command:

> ```
> echo -e '\n# enable environment modules\nif [ -f /usr/share/modules/init/bash ]; then\n    . /usr/share/modules/init/bash\nelif [ -f /usr/share/Modules/init/bash ]; then\n    . /usr/share/Modules/init/bash\nfi\nif [ "x$MODULESHOME" != "x" ]; then\n    module use --append /usr/local/share/environment-modules\nfi\n' | sudo tee -a /etc/bash.bashrc > /dev/null
> ```

which will append those lines to the end of the file but note that it is often better to insert this by hand before the activation of bash completion (so that module commands can be auto completed too).

Clone this git repository into /usr/local/share/environment-modules:

```
sudo mkdir -p /usr/local/share/environment-modules
cd /usr/local/share
sudo chgrp adm environment-modules
sudo chmod g+w environment-modules
git clone git@github.com:TerraFERMA/environment-modules.git
```

Modules should now be available on next login.


