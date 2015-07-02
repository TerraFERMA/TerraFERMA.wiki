<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
[Home](Home)

- [tfplot](#tfplot)
- [tfplot_meshfunctions](#tfplot_meshfunctions)
- [tfbuild](#tfbuild)
- [tfsimulationharness](#tfsimulationharness)
  - [Runs](#runs)
  - [Parameter Sweeps](#parameter-sweeps)
  - [Variables and Testing](#variables-and-testing)
- [updatetfml](#updatetfml)
- [updateshml](#updateshml)
- [buckettools python module](#buckettools-python-module)
  - [parser](#parser)
  - [vtktools](#vtktools)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->


# tfplot

`tfplot` is a plotting tool for quickly interrogating the contents of [diagnostics](Documentation#diagnostics) files.  It can be
called as:

    tfplot <diagnostics file name>

where the diagnostics file name corresponds to a [statistics](Documentation#statistics) (`.stat`), [steady
state](Documentation#steady_state) (`.steady`), [detectors](Documentation#detectors) (`.det`) or
[convergence](Documenntation#convergence) (`.conv`) file output by TerraFERMA.

Once opened, the plot can be manipulated using the keys:

* `r` - refresh data (update bounds)
* `R` - refresh data (maintain bounds)
* `l` - switch to line plot
* `s` - switch to scatter plot
* `x` - toggle between linear and logarithmic x-axis
* `y` - toggle between linear and logarithmic y-axis
* `q` - quit

If called with multiple filenames `tfplot` will attempt to interpret them as checkpointed files from the same simulation (requiring
the content names to match).  `tfplot` additionally accepts `-h` and `-v` command line arguments for help and verbose output
respectively

For more complicated plotting requirements see the [buckettools python module](#buckettools-python-module) below.

**Acknowledgement:** `tfplot` was modified from [Fluidity's](http://fluidityproject.github.io) `statplot` tool.

# tfplot_meshfunctions

`tfplot_meshfunction` is a simple script to quickly plot [DOLFIN](Documentation#DOLFIN) meshfunctions.  It is intended to be used
with cellfunctions and facetfunctions output from functionals in TerraFERMA (`/system/functional/output_cell_function` and
`/system/functional/output_facet_function`).  It can be called with:

    tfplot_meshfunction -m <mesh file name> <meshfunction file name>

where the mesh and meshfunction files are output from TerraFERMA (a mesh file is output if either a cell or facet function is requested
even if an internal mesh is being used).  Note that cell and facet function output is only available in serial.

# tfbuild

`tfbuild` is a simple script to quickly [configure TerraFERMA simulations](Running TerraFERMA#tfbuild).  It wraps a direct call to
CMake to slightly simplify the build process.  It can be called as:

    tfbuild <tfml file name>

which will take the given tfml file, create a build directory and configure the build.

By default the build directory will be named `build`.  This can be modified with the `-d` command line argument.  Also, by default the
build will be configured to name the executable the basename of the tfml file.  This can be modified with the `-e` command line
argument.  Additionally `-a` allows required input files to be linked to the build directory.

To modify the CMake process, additional CMake arguments can be passed using `-D` or by setting the environment variable
`TF_CMAKE_EXTRA_DARGS`.  CMake can also be invoked in interactive mode using `ccmake` (if installed) using `-i`.

Command line help is available using `-h`.

# tfsimulationharness

`tfsimulationharness` is a tool for managing suites of TerraFERMA simulations and their dependencies.  It takes its own options file
with the extension `.shml` for *simulation harness markup language*, an xml syntax with rules provided by the simulation harness
[schema](Documentation#schema).  While a tfml file describes a single TerraFERMA simulation, a shml file (in combination with one or
more tfml files) can be used to describe a suite of simulations and their dependencies over a range of parameters.

A shml file can be opened and editted in [diamond](Documentation#diamond), just like a tfml file:

    diamond <shml file name>

Once open the simplest shml file should set the:

* length - an approximate length of the simulation

  This is meant to be a guide to users but is only used by the simulation harness itself if asked to only run simulations of a
certain length (see the `-l` command line argument below).

* owner - indicate the simulation designer

  Again, this is intended as a guide to users who come across the shml and it sonly used by the simulation harness itself if asked
to filter based on owner (see the `-o` command line argument below).

* description - a brief description of the simulation the shml file is designed to run

  Purely for documenting purposes, users are encouraged to enter a description of the simulation here.

* input_file - provide the name of the input tfml file name for the simulation

  This option will need to be activated by turning on the `/simulations` tab and at least one `/simulations/simulation` in
[diamond](Documentation#diamond).  You should then enter the associate tfml file name.  

  After activating a simulation (`/simulations/simulation`) it will also be necessary to give the simulation a name.

Having set these options the simulation harness is capable of reading the shml file and running TerraFERMA through it (obviously
this is a very simple example where it would have been just as easy to run the simulation manually).  The command:

    tfsimulationharness --run <shml file name>

will configure, build and run the simulation.  Repeated invocation of the command will rebuild only if necessary and rerun the
simulation.  To only configure, use `--configure` instead of `--run`.  Similarly to only build use `--build`.  
The simulation harness will automatically construct a directory structure to manage the build and output.  In this
simple case the build will be found in `<tfml file name>.build/build` while the simulation output will be in `<tfml file
name>.run/run_0`.

Other options that may be useful to set in a simple shml file are:

* required_input - provide paths to any files required by the simulation as input

  Files listed here will be automatically copied into the run directory so that they are available for the simulation.

* required_output - provide the names of any files that this simulation must output

  This list is used to judge whether a simulation has successfully completed or not.  By default a simulation will not rerun if all
its required_output is found to be present (and its input hasn't changed).  This behaviour can be changed by varying the run_when
option from the default, `input_changed_or_output_missing`, to the other options, `input_changed`, `output_missing`, `always`,
`never`.

## Runs

The `simulation` tab(s) in the shml file always describe TerraFERMA simulations however the simulation harness is also capable of
running other programs.  This functionality is primarily intended to describe dependencies of simulations, like mesh generators or
other preprocessors.  These can be described under a `run` tab and if, as is usual, this is to describe a dependency of a simulation
then this should be activated by turning on the `/simulations/simulation/dependencies` tab to reveal a `run`.  Note that simulation
dependencies can also be other simulations, hence `simulation` tabs are also available.  Each `run` will need
a name and the following suboptions should be completed or activated:

* input_file - provide the name of the input to whatever program is being called

  This file can be any generic configuration file.  If it happens to be a schema-driven SPuD file then you can indicate this with
the suboption `spud_file`.

* required_output - provide the filename(s) of the output of this run that is needed by its parent simulation (if any)

  If this run has been activated as a dependency of a simulation then any files listed here will be copied to the run directory for
that simulation. 

* commands - provide a list of shell commands that will be run

  Commands listed here will be run and should produce the output listed above in required_output.

## Parameter Sweeps

The real power of the simulation harness comes when running a simulation over some parameter space.  This functionality can be
turned on by activating the `/simulations/simulation/parameter_sweep` option in the highest level simulation.  This allows you to
specify any number of parameters to explore.  After activating a `parameter` tab and giving it a name you can specify suboptions
describing:

* values - a comma, semicolon or space separated list of parameter values

  Enter the values of the parameter that are being considered in this sweep.

* update - provide python code to update the input file with the parameter values

  If this simulation depends on this parameter then activate this option to provide python code to update the input_file.  Generally
if this simulation doesn't depend on this parameter then one of its dependencies does so there's no need to activate this option
here - instead activate it beneath the dependency.

  When dealing with a simulation the input_file will be loaded by the simulation harness by SPuD's libspud python interface.  It can
then be editted by providing update code like:
  ```
  import libspud
  libspud.set_option(<path to relevant option in tfml file>, <type>(<parameter name>))
  ```
  Where the SPuD path to the option in the tfml file needs to be provided.  The parameter value is supplied as a string (to avoid
floating point inaccuracies and so that the values can be used consistently in the output directory structure) so needs to be converted to the
correct type (e.g. float, int etc.).

  A suboption of the `update` tab is a switch for `single_build`, which indicates if this modification of the input file is a
runtime option or (if left deactivated) a compile time option.  If you are uncertain about this it is best to leave this option
unchecked as it will only cost an extra recompilation.  A general rule of thumb is that modifying [UFL](Documentation#ufl),
[forms](Documentation#form), [functionals](Documentation#functional), C++ code or elements will require a recompilation.  Editting
constant values, resolution or python code will not require recompilation and hence can have the `single_build` option turned on.

Dependencies can also access the parameter sweep.  Beneath any dependency simply turn on the `parameter_sweep` option.  Activate
(and give the *same* names to) as many parameters from the dependency's direct parent as the dependency (or its children) require.
Dependencies cannot modify the list of parameter values.  This can only be done at the highest level of the tree.  Instead
dependencies inherit the values from their parents and can only modify their own input files based on the values provided to them
using one option:

* update - provide python code to update the input file with the inherited parameter values

  If the dependency is itself a `simulation` then the input_file is again loaded using the libspud python interface.  Similarly, for
`run` dependencies where the input_file was listed as a SPuD file (`input_file/spud_file`).  However, if the input_file for a `run`
dependency is not a SPuD file then it is loaded as a simple string and made available through the python variable `input_file`.
This can be editted most easily using the string.Template python module.  For example:

  ```
  from string import Template as template
  input_file = template(input_file).safe_substitute({"<parameter name>":<parameter name>})
  ```
  where we have assumed that the initial input_file had suitable tags left for such substitution.  Obviously this is just one way of
updating these files and the simulation harness accepts any valid python in these code snippets so there is lots of scope for
alternative methods.

## Variables and Testing

The simulation harness can also be used to interrogate output from the simulations and runs the shml file describes.  This is done
by activating the `variables` tab and activating as many `variable` elements as desired.  Each variable should be named and have
python code describing how some output should be interrogated.  The code must set a variable with the same name as given to the
`variable` element it belongs to.

For example, to assign the final time of a simulation to the variable 'finish_time' using the buckettools python module (see
[below](buckettools-python-module)) use:
```
from buckettools.statfile import parser
stat = parser("<output base name>.stat")
finish_time = stat["ElapsedTime"]["value"][-1]
```

Variables assigned in this way are stored, collated and made available in the testing section of the shml file.  This can be found
be activating the `/tests` element and activating as many `/tests/test` as you want.  All variable names are available here as:

* a single value - if only a single simulation was run

* a list of values - if a single simulation was run multiple times (using e.g.
`/simulations/simulation/parameter_sweep/number_runs`)

* a nested list of values - if a single simulation was run over a parameter sweep

# updatetfml

# updateshml

# buckettools python module

## parser

## vtktools

