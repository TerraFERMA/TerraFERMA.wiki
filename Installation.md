<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
[TerraFERMA Home](http://terraferma.github.io) | [Wiki Home](Home)

- [Docker](#docker)
- [Manual Installation](#manual-installation)
  - [Ubuntu](#ubuntu)
    - [Dependency Installation](#dependency-installation)
      - [PETSc](#petsc)
      - [FEniCS](#fenics)
      - [SPuD](#spud)
    - [TerraFERMA Installation](#terraferma-installation)
    - [Final Steps](#final-steps)
      - [Testing](#testing)
      - [Environment](#environment)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

[TerraFERMA](http://terraferma.github.io) has numerous dependencies so can be a little daunting to install.  Here we provide
instructions for installing [manually](#manual-installation) and [using docker](#docker).

Creating an executable using TerraFERMA is a two step process.  The instructions below detail the installation of a standalone
library and supporting scripts and other files that, together with various dependencies, provide an interface for the user
to describe their model.  User input is then required before an executable is generated.  For more details on this second step see the
[running TerraFERMA](Running-TerraFERMA) and [documentation](Documentation) sections of the wiki.

# Docker

[Docker](https://www.docker.com/) automates the deployment of Linux applications by building them
inside software containers that contain everything the application needs to run.  For our purposes, these containers can be thought 
of like virtual machines but have a much reduced overhead (depending on the operating system they run on).   We provide several
[Docker images](https://github.com/orgs/TerraFERMA/packages) describing different versions of TerraFERMA.  These run TerraFERMA inside
an Ubuntu container and are automatically built on [GitHub actions](https://github.com/TerraFERMA/TerraFERMA/actions) where they are
also tested after every commit.

To get started with TerraFERMA through Docker, first [install Docker](https://docs.docker.com/engine/install/).

Then, to use the latest development version on *Linux* use:

    cd <working directory to be shared>
    docker run --rm -it -e DISPLAY=${DISPLAY} -v ${PWD}:/home/tfuser/shared -e HOST_UID=`id -u` -e HOST_GID=`id -g` -v /tmp/.X11-unix:/tmp/.X11-unix ghcr.io/terraferma/dev:focal

On some systems (and for some users) it may also be necessary to run

    xhost local:$USER

before the `docker run` command, or

    xhost local:root

if running Docker using `sudo`.

On a *Mac*:  these instructions assume that 

* You have installed XQuartz
* You have set the XQuartz security preferences to "Allow Connections from Network Clients" ![](figures/xquartz_preference.png)

Then start XQuartz, find the machine's IP address, and set the xhost

    open -a XQuartz
    ip=$(ifconfig en0 | grep inet | awk '$1=="inet" {print $2}')
    xhost + ${ip}
    
Note that this command may produce ambiguous IP addresses on some systems. In this case please modify it to select the active address on the machine. 

To run docker use:

    cd <working directory to be shared>
    docker run --rm -it -e DISPLAY=${ip}:0 -v ${PWD}:/home/tfuser/shared ghcr.io/terraferma/dev:focal

When you are finished running docker, you may unset the xhost

    xhost - ${ip}

Either `docker run` commands above will automatically download the latest TerraFERMA Docker image from `ghcr.io/terraferma/dev:focal`,
run a Docker container based on that image interactively and with a pseudo-tty connection (`-it`), and place the user in a bash shell 
with a full installation of TerraFERMA available. Additionally the container will be automatically removed on exiting the shell
(`--rm`).  In addition we have mounted the current working directory into a shared directory (`/home/tfuser/shared`) on the Docker
container (`-v ${PWD}:/home/tfuser/shared`) and enabled the display to be shared by setting the `DISPLAY` environment variable
appropriately (`-e DISPLAY=${DISPLAY}` on *Linux* or `-e DISPLAY=${ip}:0` on *Mac*).  Sharing the display on *Linux* also requires
an additional directory to be shared (`-v /tmp/.X11-unix:/tmp/.X11-unix`).  On *Linux* our image also allows us to set the user and
host ids to that of the host system (`` -e HOST_UID=`id -u` -e HOST_GID=`id -g` ``).  This isn't required on a *Mac*. See the Docker 
documentation for instructions on retaining, naming and reconnecting to containers.

In addition to `ghcr.io/terraferma/dev:focal`, we provide several different Docker configurations that can be used in the more generic
format `ghcr.io/terraferma/<image name>:<tag name>`. Where `<image name>` and `<tag name>` should be chosen from the following lists.

| `<image name>` | description                                                                      |
|-----------|-----------------------------------------------------------------------------------|
| `dev`     | A fully functional deployment of TerraFERMA and all its required dependencies.     |
| `dev-env` | Only dependencies installed.  TerraFERMA not installed.  Intended for developers.  |
| `base`    | A stripped down Ubuntu container.  No dependencies or TerraFERMA installed.      |

| `<tag name>` | description                                                                    |
|-----------|-----------------------------------------------------------------------------------|
| `focal`  | Multiarchitecture Docker manifest based on an ubuntu 20.04 focal image. Optimized build. |
| `focal-amd64`  | AMD64 architecture Docker image based on an ubuntu 20.04 focal image. Optimized build. |
| `focal-arm64`  | ARM64 architecture Docker image based on an ubuntu 20.04 focal image. Optimized build. |
| `focal-debug`  | Multiarchitecture Docker manifest based on an ubuntu 20.04 focal image. Debugging build. |
| `focal-debug-amd64`  | AMD64 architecture Docker image based on an ubuntu 20.04 focal image. Debugging build. |
| `focal-debug-arm64`  | ARM64 architecture Docker image based on an ubuntu 20.04 focal image. Debugging build. |

To keep up with the most up to date version of TerraFERMA through docker it is necessary to update the image periodically, e.g.:

    docker pull ghcr.io/terraferma/dev:focal

as the image is only downloaded automatically the first time it is run.

Once running the `ghcr.io/terraferma/dev:focal` Docker image provides the user with access to a fully functional installation of TerraFERMA.  In the home directory the image contains symbolic links to the pre-installed [test and tutorial suites](Testing) where various input files can be browsed and run.  Alternatively other files can be imported into, shared with or designed in the container.  For more details on building models see the 
[running TerraFERMA](Running-TerraFERMA) and [documentation](Documentation) sections of the wiki, particularly the [cookbook](Documentation#cookbook).


# Manual Installation

## Ubuntu 

These instructions describe the installation of TerraFERMA as tested on a clean [Ubuntu](http://www.ubuntu.com) 20.04LTS and 22.04LTS system however they
are known to work with minor modifications on other versions as well.  
This guide is therefore intended to be customizable by more experienced users.  We encourage others to try using the supplied Docker
images instead.

### Dependency Installation

TerraFERMA has three major dependencies:

* [PETSc](https://www.mcs.anl.gov/petsc)
* [FEniCS](http://fenicsproject.org)
* [SPuD](https://www.imperial.ac.uk/engineering/departments/earth-science/research/research-groups/amcg/software/spud/)

In the course of installing these we also end up installing some of their dependencies:

* [SuiteSparse](http://faculty.cse.tamu.edu/davis/suitesparse.html)
* [Hypre](http://acts.nersc.gov/hypre/)
* [ML](https://trilinos.org/packages/ml/)
* [ParMETIS](http://glaros.dtc.umn.edu/gkhome/metis/parmetis/overview)
* [METIS](http://glaros.dtc.umn.edu/gkhome/metis/metis/overview)
* [BLACS](http://www.netlib.org/blacs/)
* [ScaLAPACK](http://www.netlib.org/scalapack/)
* [MUMPS](http://mumps.enseeiht.fr/)

though fortunately this is made a lot easier by PETSc (see [below](#petsc)).  

In addition we have some lighter-weight dependencies on, for example, version control software, various python modules and compilers, amongst other things:

* [Git](https://git-scm.com/)
* [GCC](https://gcc.gnu.org/)
* [CMake](http://www.cmake.org/)
* [Open MPI](http://www.open-mpi.org/)
* [Flex](http://flex.sourceforge.net/)
* [BLAS](http://www.netlib.org/blas/)
* [LAPACK](http://www.netlib.org/lapack/)
* [Python](https://www.python.org/)
* [NumPy](http://www.numpy.org/)
* [SciPy](http://www.scipy.org/)
* [matplotlib](http://matplotlib.org/)
* [PLY](http://www.dabeaz.com/ply/)
* [SymPy](http://www.sympy.org/)
* [pytest](http://pytest.org/latest/)
* [SWIG](http://www.swig.org/)
* [Boost](http://www.boost.org/)
* [Eigen](http://eigen.tuxfamily.org/)
* [VTK](http://www.vtk.org/)
* [HDF5](https://www.hdfgroup.org/HDF5/)
* [CppUnit](http://sourceforge.net/projects/cppunit/)
* [GMsh](http://geuz.org/gmsh/)

Many of these are dependencies of either PETSc or FEniCS rather than TerraFERMA directly.  Luckily, in Ubuntu the installation of
these is trival (assuming sudo permissions are available):

    sudo apt install git \
                     gcc \
                     g++ \
                     gfortran \
                     cmake \
                     flex \
                     libeigen3-dev \
                     libboost-dev \
                     libboost-filesystem-dev \
                     libboost-program-options-dev \
                     libboost-iostreams-dev \
                     libboost-timer-dev \
                     libhdf5-dev \
                     libhdf5-openmpi-dev \
                     libopenblas-dev \
                     gmsh \
                     wget \
                     gir1.2-gtksource-3.0 \
                     gir1.2-gtk-3.0 \
                     adwaita-icon-theme-full \
                     2to3 \
                     tcl \
                     ack \
                     vim \
                     evince \
                     latexmk \
                     texlive-latex-recommended \
                     texlive-latex-extra \
                     python3 \
                     python3-ipdb \
                     python3-numpy \
                     python3-scipy \
                     python3-sympy \
                     python3-matplotlib \
                     python3-ply \
                     python3-pytest \
                     python3-setuptools \
                     python3-h5py \
                     python3-mpi4py \
                     python3-dev \
                     python3-future \
                     python3-gi \
                     python3-lxml \
                     cython3 \
                     python3-cairocffi \
                     python3-cairo \
                     python3-gi-cairo \
                     python3-pip \
                     python3-meshio \
                     python3-pybind11 \
                     python3-pkgconfig \
                     vtk7 \
                     python3-vtk7


This leaves only the major dependencies of [PETSc](#petsc), [FEniCS](#fenics) and [SPuD](#spud), which we will install below to a
common `INSTALL_PREFIX` path:

    export INSTALL_PREFIX=<installation path>   # edit here to enter an installation prefix

#### PETSc

Comprehensive installation instructions for PETSc can be found on the [PETSc homepage](https://www.mcs.anl.gov/petsc).  Here we
outline our typical installation procedure.

At the time of writing, the latest tested version of PETSc is 3.17.1.  To get this version, simply clone:

    git clone -b v3.17.1 https://gitlab.com/petsc/petsc.git

into a suitable location.

Once downloaded, change into the petsc directory:

    cd petsc

and configure with instructions to download and install the majority of our second tier of dependencies above:

    python3 ./configure --COPTFLAGS="-O3" \
                        --CXXOPTFLAGS="-O3" \
                        --FOPTFLAGS="-O3" \
                        --with-shared-libraries=1 \
                        --with-debugging=0 \
                        --with-openblas-lib=/usr/lib/$(uname -i)-linux-gnu/libopenblas.so \
                        --download-suitesparse=1 \
                        --download-hypre=1 \
                        --download-ml=1 \
                        --download-parmetis=1 \
                        --download-metis=1 \
                        --download-blacs=1 \
                        --download-scalapack=1 \
                        --download-mumps=1 \
                        --download-cmake=1 \
                        --prefix=$INSTALL_PREFIX

Note that we typically provide a prefix for installation, which needs modifying above.  Following successful configuration, build
PETSc using:

    make PETSC_DIR=<petsc clone path> PETSC_ARCH=<architecture> all

where, again, the directory and architecture will need modifying.  The PETSc configure process will guide you through the correct
values here and it is normally easier just to copy the commands they suggest.

Finally, once the build is complete, install PETSc to your installation prefix:

    make PETSC_DIR=<petsc clone path> PETSC_ARCH=<architecture> install

We also recommend you run the PETSc tests:

    make PETSC_DIR=$INSTALL_PREFIX PETSC_ARCH="" check

to double check that the installation was succesful.  If these run successfully it should then be possible to return to the source
directory:

    cd ../

#### FEniCS

FEniCS provides detailed installation instructions on [their homepage](http://fenicsproject.org) for the 2019.1.0 version of FEniCS,
which we use.  What follows is our typical
manual installation method on our Ubuntu development platforms.

We use five components of FEniCS, which we maintain our own forks and branches of:

* [UFL](https://bitbucket.org/tferma/ufl)
* [FIAT](https://bitbucket.org/tferma/fiat)
* [DIJITSO](https://bitbucket.org/tferma/dijitso)
* [FFC](https://bitbucket.org/tferma/ffc)
* [DOLFIN](https://bitbucket.org/tferma/dolfin)

Unlike with PETSc, these forks do differ from the main repositories ([UFL](https://bitbucket.org/fenics-project/ufl),
[FIAT](https://bitbucket.org/fenics-project/fiat), [DIJITSO](https://bitbucket.org/fenics-project/dijitso), [Instant](https://bitbucket.org/fenics-project/instant),
[FFC](https://bitbucket.org/fenics-project/ffc), [DOLFIN](https://bitbucket.org/fenics-project/dolfin)), containing modifications
and extra features to allow them to interact with TerraFERMA.  At the time of writing these modifcations exist mostly in DOLFIN,
with some minor changes to FFC.  This varies as features and bug fixes get merged into the main FEniCS repositories.

For a typical production build we use the `tferma-master-2019.1.0` branch of our forks, which is the default branch after cloning into a
suitable location:

    git clone https://bitbucket.org/tferma/ufl.git
    git clone https://bitbucket.org/tferma/fiat.git
    git clone https://bitbucket.org/tferma/dijitso.git
    git clone https://bitbucket.org/tferma/ffc.git
    git clone https://bitbucket.org/tferma/dolfin.git

In addition we need to set some environment variables so that we can find PETSc and the other FEniCS components:

    export PETSC_DIR=$INSTALL_PREFIX
    export PATH=$INSTALL_PREFIX/bin:$INSTALL_PREFIX/local/bin:$PATH
    PYVER=`python3 -c "import platform; print('.'.join(platform.python_version_tuple()[:2]))"`
    export PYTHONPATH=$PYTHONPATH:$INSTALL_PREFIX/lib/python$PYVER/site-packages:$INSTALL_PREFIX/local/lib/python$PYVER/dist-packages

The first four components (UFL, FIAT, Dijitso and FFC) require only a simple python based configuration process:

    cd ufl
    pip3 install --no-dependencies --prefix=$INSTALL_PREFIX .
    cd ../

    cd fiat
    pip3 install --no-dependencies --prefix=$INSTALL_PREFIX .
    cd ../

    cd dijitso
    pip3 install --no-dependencies --prefix=$INSTALL_PREFIX .
    cd ../

    cd ffc
    pip3 install --no-dependencies --prefix=$INSTALL_PREFIX .
    cd ../

where the installation path should be modified above if necessary.

DOLFIN uses CMake for configuration, which allows out-of-tree builds:

    cd dolfin
    mkdir build
    cd build

Rather than setting environment variables manually like above, we generally use environment modules to more easily manage these
variables (see [below](#environment)) but for simplicity stick to the manual method in this explanation.  Once the
environment is set by your preferred method, DOLFIN can be configured using:

    cmake -DCMAKE_BUILD_TYPE=Release \
          -DDOLFIN_ENABLE_CHOLMOD:BOOL=OFF \
          -DDOLFIN_ENABLE_UMFPACK:BOOL=OFF \
          -DDOLFIN_ENABLE_TRILINOS:BOOL=OFF \
          -DDOLFIN_ENABLE_SLEPC:BOOL=OFF  \
          -DMETIS_LIBRARY=${PETSC_DIR}/lib/libmetis.so \
          -DPARMETIS_INCLUDE_DIRS=${PETSC_DIR}/include \
          -DPARMETIS_LIBRARY=${PETSC_DIR}/lib/libparmetis.so \
          -DCMAKE_INSTALL_PREFIX=${INSTALL_PREFIX} \
          ../.

Once configured, DOLFIN can be built in the build directory:

    make

And then installed to the selected installation prefix:

    make install

Setting the following environment variables will allow your installation to be found
and used by TerraFERMA:

    export LD_LIBRARY_PATH=$INSTALL_PREFIX/lib:$LD_LIBRARY_PATH
    export PKG_CONFIG_PATH=$INSTALL_PREFIX/lib/pkgconfig:$PKG_CONFIG_PATH

Before moving on from FEniCS though, the python components of DOLFIN also need to be installed:

    cd ../python
    pip3 install --no-dependencies --prefix=$INSTALL_PREFIX .

Thereby completing the installation of FEniCS and allowing you to return to the source directory:

    cd ../../

#### SPuD

Detailed installation instructions for SPuD are available on its
[homepage](https://www.imperial.ac.uk/engineering/departments/earth-science/research/research-groups/amcg/software/spud/).  It can
be easily installed from source.  First, checkout the source into a suitable location:

    git clone https://github.com/FluidityProject/spud.git

The spud source is now ready for configuration, building and installation:

    cd spud
    ./configure --prefix=$INSTALL_PREFIX
    make
    make install
    cd ../

If installing from source you will need to set:

    export SPUD_DIR=$INSTALL_PREFIX

in order for TerraFERMA to find the installation in the next step.

### TerraFERMA Installation

Once all the dependencies are installed, we can finally begin building the library component of TerraFERMA.  First clone it into a
suitable location:

    git clone https://github.com/TerraFERMA/TerraFERMA.git

Like [FEniCS](#fenics), TerraFERMA uses CMake so allows out-of-tree builds:

    cd TerraFERMA
    mkdir build
    cd build
    cmake -DCMAKE_INSTALL_PREFIX=${INSTALL_PREFIX} \
          ../.

where a suitable installation path needs to be specified.  Building and installing then simply involves:

    make
    make install

Before using TerraFERMA you need to set some additional environment variables:

    export TF_CMAKE_PATH=$INSTALL_PREFIX/share/terraferma/cpp
    export CMAKE_MODULE_PATH=$INSTALL_PREFIX/share/buckettools/cmake/modules
    export DIAMOND_CONFIG_PATH=$INSTALL_PREFIX/share/buckettools/diamond:$DIAMOND_CONFIG_PATH
    export OMP_NUM_THREADS=1

where the final variable instructs OpenMP to only use a single thread.

### Final Steps

#### Testing

Once installed and the environment is set correctly, we recommend running the TerraFERMA test suite to confirm that everything has
been configured correctly.  To do this, in the build directory simply run:

    make run_quicktests

This builds, runs and interrogates a series of short tests, mainly consisting of manufactured solution convergence tests and other
simple (but fundamental) problems.  This may take some time however at the end the number of passes and failures will be reported
along with a summary of the names of any failing tests.

#### Environment

Setting all the environment variables above can be annoying, especially as many of them will need to be set every time TerraFERMA is
run in a new shell.  To make this easier both DOLFIN and TerraFERMA produce configuration files that can be sourced (manually or
from your shell configuration file) to correctly set the environment.  Details about the location of these files are printed to screen after
installation of each package.

In addition to sourcing these files, you should set:

    export PETSC_DIR=$INSTALL_PREFIX
    export SPUD_DIR=$INSTALL_PREFIX
    export OMP_NUM_THREADS=1

This can still be inconvenient if you wish to change environments.  To improve this situation we generally use
[environment modules](http://modules.sourceforge.net/) to manage our shell environment.

Environment modules can be installed on Ubuntu using apt:

    sudo apt install environment-modules

After which you need to source the module configuration file:

    . /etc/profile.d/modules.sh

or open a new terminal.

You then need a module files that correctly configure the environment. The following provides a template for a module file called
`terraferma` that automatically sets the correct environment:
```
#%Module1.0
proc ModulesHelp { } {
        global dotversion

        puts stderr "   Sets environment for TerraFERMA."
}
module-whatis "Sets environment for TerraFERMA"

set install_prefix <installation path> # edit here to enter the installation prefix that was used
set python_version <python version>    # edit here to enter the python version, e.g. 3.8, 3.10 or 3.12

# Standard paths
setenv        PETSC_DIR                $install_prefix
setenv        SPUD_DIR                 $install_prefix
setenv        TF_CMAKE_PATH            $install_prefix/share/terraferma/cpp
prepend-path  CMAKE_MODULE_PATH        $install_prefix/share/buckettools/cmake/modules
prepend-path  PATH                     $install_prefix/local/bin
prepend-path  PATH                     $install_prefix/bin
prepend-path  PYTHONPATH               $install_prefix/local/lib/python$python_version/site-packages
prepend-path  PYTHONPATH               $install_prefix/lib/python$python_version/site-packages
prepend-path  PKG_CONFIG_PATH          $install_prefix/lib/pkgconfig
prepend-path  DIAMOND_CONFIG_PATH      $install_prefix/share/buckettools/diamond
prepend-path  LD_LIBRARY_PATH          $install_prefix/lib
prepend-path  MANPATH                  $install_prefix/share/man
setenv        OMP_NUM_THREADS          1
```

Note that a module file for TerraFERMA is also produced automatically during the installation process and can also be used as a template.  
See the notes printed to screen after installation for details of its location.

Once appropriately edited the module can then be used to set the environment using:

    module use <modulefile locate> # edit here to set the modulefile location
    module load terraferma

This can be very useful for running TerraFERMA but can also be used during installation.  Loading this module file *after* the
installation of PETSc means that all subsequent commands setting the environment detailed above can be skipped during the
installation process.



