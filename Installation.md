[Home](Home)

* [Manual Installation](#manual-installation)
* [Installation via Dorsal](#installation-via-dorsal)

[TerraFERMA](http://terraferma.github.io) has numerous dependencies so can be a little daunting to install.  Here we provide
instructions for installing [manually](#manual-installation) and via a modified version of the [Dorsal
script](#installation-via-dorsal), originally designed for [FEniCS](http://fenicsproject.org).

Creating an executable using TerraFERMA is a two step process.  The instructions below detail the installation of a standalone
library and supporting scripts and other files that, together with various dependencies, provide an interface for the user
to describe their model.  User input is then required before an executable is generated.  For more details on this second step see the
[running TerraFERMA](Running TerraFERMA) and [documentation](Documentation) sections of the wiki.

# Manual Installation

## Ubuntu 14.04

These instructions describe the installation of TerraFERMA on a clean [Ubuntu](http://www.ubuntu.com) 14.04LTS system however they are known to work
on more recent versions as well.  Installation on a range of Ubuntu versions is also possible using [Dorsal](#installation-via-dorsal) however by default that method installs a lot of dependencies that may duplicate previously installed packages.  This
guide is therefore intended to be customizable by more experienced users so that such duplication may be avoided.

[Ubuntu](http://www.ubuntu.com) is our primary development platform and where we have most experience/resources for fixing problems.
If you can`t find your preferred operating system in our list of [supported platforms](Supported Platforms] but want to give
TerraFERMA a try we recommend installing an Ubuntu virtual machine as a first step (either manually or using Dorsal).  The following
steps are what we typically follow on our development platforms.

### Dependencies

TerraFERMA has three major dependencies:

* [PETSc](https://www.mcs.anl.gov/petsc)
* [FEniCS](http://fenicsproject.org)
* [SPuD](http://www3.imperial.ac.uk/earthscienceandengineering/research/amcg/spud)

In the course of installing these we also end up installing some of their dependencies:

* [SuiteSparse](http://faculty.cse.tamu.edu/davis/suitesparse.html)
* [Hypre](http://acts.nersc.gov/hypre/)
* [ML](https://trilinos.org/packages/ml/)
* [ParMETIS](http://glaros.dtc.umn.edu/gkhome/metis/parmetis/overview)
* [METIS](http://glaros.dtc.umn.edu/gkhome/metis/metis/overview)
* [BLACS](http://www.netlib.org/blacs/)
* [ScaLAPACK](http://www.netlib.org/scalapack/)
* [MUMPS](http://mumps.enseeiht.fr/)

though foruntately this is made a lot easier by PETSc (see [below](#petsc)).  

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
* [SWIG](http://www.swig.org/)

Luckily, in Ubuntu the installation of these is trival (assuming sudo permissions):

    sudo apt-get install git \
                         gcc g++ gfortran \
                         cmake \
                         openmpi-bin libopenmpi-dev \
                         flex \
                         libblas-dev \
                         liblapack-dev \
                         python \
                         python-numpy \
                         python-scipy \
                         python-matplotlib \
                         swig2.0

This leaves only the major dependencies of [PETSc](#petsc), [FEniCS](#fenics) and [SPuD](#spud).

#### PETSc

Comprehensive installation instructions for PETSc can be found on the [PETSc homepage](https://www.mcs.anl.gov/petsc).  Here we
outline our typical installation procedure.

We maintain our own fork of PETSc at [https://bitbucket.org/tferma/petsc](https://bitbucket.org/tferma/petsc).  At the time of
writing there are no modifications when compared to the [main PETSc repository](https://bitbucket.org/petsc/petsc) (except that our
fork tends to lag behind the main repository).  We maintain a
separate fork simply as a method of marking the latest version that TerraFERMA is known to compile with, which is typically on the
```maint``` branch.

To get our PETSc fork (and preferred branch), simply clone:

    git clone https://bitbucket.org/tferma/petsc.git

into a suitable location.

Once downloaded, change into the petsc directory:

    cd petsc

and configure with instructions to download and install the majority of our second tier of dependencies above:

    ./configure --with-clanguage=C++ \
                --with-shared-libraries=1 \
                --download-suitesparse=1 \
                --download-hypre=1 \
                --download-ml=1 \
                --download-parmetis=1 \
                --download-metis=1 \
                --download-blacs=1 \
                --download-scalapack=1 \
                --download-mumps=1 \
                --with-debugging=0 \                # only recommended for production runs
                --prefix=<petsc installation path>  # edit here to enter an installation path

Note that we typically provide a prefix for installation, which needs modifying above.  Following successful configuration, build
PETSc using:

    make PETSC_DIR=<petsc clone path> PETSC_ARCH=<architecture> all

where, again, the directory and architecture will need modifying.  The PETSc configure process will guide you through the correct
values here and it is normally easier just to copy the commands they suggest.

Finally, once the build is complete, install PETSc to your prefix installation path:

    make PETSC_DIR=<petsc clone path> PETSC_ARCH=<architecture> all

We also recommend you run the PETSc tests:

    make PETSC_DIR=<petsc installation path> PETSC_ARCH="" test

to double check that the installation was succesful.

#### FEniCS

FEniCS provides detailed installation instructions on [their homepage](http://fenicsproject.org), including more automated methods
through packages like [HashDist](https://hashdist.github.io/) and [Docker](https://www.docker.com/).  What follows is our typical
manual installation method on our Ubuntu development platforms.

We use five components of FEniCS, which we maintain our own forks and branches of:

* [UFL](https://bitbucket.org/tferma/ufl)
* [FIAT](https://bitbucket.org/tferma/fiat)
* [Instant](https://bitbucket.org/tferma/instant)
* [FFC](https://bitbucket.org/tferma/ffc)
* [DOLFIN](https://bitbucket.org/tferma/dolfin)

Unlike with PETSc, these forks do differ from the main repositories ([UFL](https://bitbucket.org/fenics-project/ufl),
[FIAT](https://bitbucket.org/fenics-project/fiat), [Instant](https://bitbucket.org/fenics-project/instant),
[FFC](https://bitbucket.org/fenics-project/ffc), [DOLFIN](https://bitbucket.org/fenics-project/dolfin)), containing modifications
and extra features to allow them to interact with TerraFERMA.  At the time of writing these modifcations exist mostly in DOLFIN,
with some minor changes to FFC.  This varies as features and bug fixes get merged into the main FEniCS repositories.

For a typical production build we use the ```tferma-master``` branch of our forks, which is the default branch after cloning into a
suitable location:

    git clone https://bitbucket.org/tferma/ufl.git
    git clone https://bitbucket.org/tferma/fiat.git
    git clone https://bitbucket.org/tferma/instant.git
    git clone https://bitbucket.org/tferma/ffc.git
    git clone https://bitbucket.org/tferma/dolfin.git

The first four components (UFL, FIAT, Instant and FFC) require only a simple python based configuration process:

    cd ufl
    python setup.py install --prefix=<fenics installation path>
    cd ../

    cd fiat
    python setup.py install --prefix=<fenics installation path>
    cd ../

    cd instant
    python setup.py install --prefix=<fenics installation path>
    cd ../

    cd ffc
    python setup.py install --prefix=<fenics installation path>
    cd ../

where the installation path should be modified above.

DOLFIN uses cmake for configuration, which allows out of tree builds:

    cd dolfin
    mkdir build
    cd build

Typically we reuse the dependencies installed via PETSc by configuring DOLFIN to find them.  In addition we need to set some
environment variables so that we can find PETSc and the other FEniCS components:

    export PETSC_DIR=<petsc installation path>                         # edit here
    export ...

    cmake -DCMAKE_BUILD_TYPE=RelWithDebInfo \
          -DDOLFIN_ENABLE_CHOLMOD:BOOL=OFF \
          -DDOLFIN_ENABLE_UMFPACK:BOOL=OFF \
          -DDOLFIN_ENABLE_TRILINOS:BOOL=OFF \
          -DDOLFIN_ENABLE_SLEPC:BOOL=OFF  \
          -DCHOLMOD_LIBRARY=${PETSC_DIR}/lib/libcholmod.a \
          -DCHOLMOD_INCLUDE_DIRS=${PETSC_DIR}/include \
          -DSUITESPARSECONFIG_LIBRARY=${PETSC_DIR}/lib/libsuitesparseconfig.a \
          -DAMD_INCLUDE_DIRS=${PETSC_DIR}/include \
          -DAMD_LIBRARIES=${PETSC_DIR}/lib/libamd.a \
          -METIS_LIBRARY=${PETSC_DIR}/lib/libmetis.so \
          -DPARMETIS_INCLUDE_DIRS=${PETSC_DIR}/include \
          -DPARMETIS_LIBRARY=${PETSC_DIR}/lib/libparmetis.so \
          -DUMFPACK_INCLUDE_DIRS=${PETSC_DIR}/include \
          -DUMFPACK_LIBRARY=${PETSC_DIR}/lib/libumfpack.a \
          -DDOLFIN_ENABLE_CGAL:BOOL=OFF \
          -DDOLFIN_ENABLE_TESTING:BOOL=ON \
          -DCMAKE_INSTALL_PREFIX=<fenics installation path> \          # edit here
          ../.

Once configured, DOLFIN can be built in the build directory:

    make

And then installed to the selected installation path:

    make install

Thereby completing the installation of FEniCS.

#### SPuD

Detailed installation instructions for SPuD are available on its
[homepage](http://www3.imperial.ac.uk/earthscienceandengineering/research/amcg/spud).  It can be most easily installed via the
available packages.

First, tell apt about the repositories:

    sudo apt add-repository ...

Then, ....


Alternatively SPuD can be installed from source.


Something about setting up schemas...


### TerraFERMA



# Installation via Dorsal

# Extras

Environment modules

