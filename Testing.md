<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
[TerraFERMA Home](http://terraferma.github.io) | [Wiki Home](Home)

- [Tests](#tests)
- [Benchmarks](#benchmarks)
- [Tutorials](#tutorials)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

The underlying libraries [PETSc](https://www.mcs.anl.gov/petsc) and [FEniCS](http://fenicsproject.org) provide the majority of [TerraFERMA's](http://terraferma.github.io)
functionality and are used extensively and successfully in numerous other projects.  However, in general, these projects are
standalone and, although functionality is shared through their use of the libraries, there is still significant scope for
implementational bugs or misuse of the libraries.  TerraFERMA aims to share more of the common model infrastructure between
models by providing access to a subset of the libraries' functionality through a common interface.  This means that testing one
model provides some reassurance as to the validity, or at least the correct functionality, of another as they will both now interact with
the libraries through a common interface.

Testing, therefore, is an essential component of TerraFERMA's strategy.  Without testing each model
run through TerraFERMA may as well be written independently.  This would involve debugging not only the physical and numerical
strategies of the model but also its implementation.  Such implementational bugs still exist in TerraFERMA however
once found they are fixed for all subsequent models (and tested on a representative sample of old ones).  This still leaves ample
scope for errors in the user input, for example singular equations or erroneous solver strategies, but at this level the user is
focussing on the physics of the problem rather than (in the majority of cases) the potential for errors in its implementation. 

Since there is still ample scope within this strategy for user errors, tests also act as a repository of example input files on which
new models can be based or to which they can be compared.  Owing to the hierarchical options tree used in TerraFERMA, such
comparison of different models is relatively easy and, thanks to
[SPuD](https://www.imperial.ac.uk/engineering/departments/earth-science/research/research-groups/amcg/software/spud/), subsets of
options can be (with a little care) copied between models without unnecessary duplication of any underlying code.

Testing not only helps ensure that changes to TerraFERMA do not adversely affect the results of previous simulations but also that
changes to the underlying libraries are also backwards-compatible.  PETSc and FEniCS are cutting-edge numerical libraries that are
under active development and so frequently change.  Creating a common interface to their functionality means that updates to the library
interfaces need only be performed in one location, not across multiple independent files as would be the case with standalone
models.  This insulates users somewhat from changing dependency versions as TerraFERMA's interface does not generally change and,
when it does, old input files can be [easily updated](Tools#updatetfml).  Meanwhile testing helps ensure that any updates to the
underlying libraries (or TerraFERMA's interface to them) that change the results of previous TerraFERMA simulations can be investigated 
before being released.

Testing therefore helps ensure reproducibility.  This is also facilitated by TerraFERMA's design where all available options are saved
in an input file, which is what the entire model is built from (other runtime input files such as meshes may also supplement this).
In many standalone models command line options systems from the libraries do provide some flexibility to users but they cannot give the
ease of reproducibility offered by an input file system, particularly a hierarchical one that guides user input.  Library command line
options are also dependent on what has been implemented in the model so, even if a library offers a particular option, it does not
mean the model supports it because the correct interface to the library may not have been implemented.  Using TerraFERMA's
hierarchical options system, only options that are available are offered and the test suites can be used to check how well tested
any particular option is.

TerraFERMA is tested through three different sets of input files (`.tfml`s), those in the [`tests`](#tests) directory of the main repository, those in a
separate [benchmarks](#benchmarks) repository and those in the [`tutorials`](#tutorials) directory of the main repository.  
Subsets of these are built, run and/or tested by the [TerraFERMA buildbot](http://sreabhan.ldeo.columiba.edu:8010) through a common [simulation
harness](Tools#tfsimulationharness) that uses its own options file system (`.shml`) to describe and (optionally) test TerraFERMA
simulations.

In the directory/repository or choice it is possible to run all simulations using the command:

    tfsimulationharness -l short --test -r -- *.shml

but note that, even only selecting the `short` tests above, this will likely take a long time so it is normally best to select some
subset of the `.shml` files to test.  The exception to this is in the `tests` directory where we encourage users to run all the
short tests to ensure installation has been successfull.  A short cut command has been provided for this so that it can be done
directly from the [out-of-tree build](Installation):

    make test 

which will copy the test input into the build directory and run the short tests.  If installing using [Dorsal](Installation#dorsal)
use:

    run_tftests

to get the same functionality in the Dorsal main directory.

# Tests

# Benchmarks

# Tutorials

