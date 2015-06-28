[Home](Home)

* [Glossary](#glossary)
* [Cookbook](#cookbook)
* [Options](#options)
* [Code Structure](#code-structure)

# Glossary

TerraFERMA adds a layer of control and guidance to the underlying libraries using a hierarchical options tree.  This is
comprehensively documented within the front-end GUI, [diamond](#diamond), and also [below](#options).  Here we provide a short glossary of the
key components of [TerraFERMA](#terraferma) and its core [dependencies](#dependencies).

## TerraFERMA

### system

The *system* is the key unit of a TerraFERMA problem.  It collects together sets of coupled [fields](#field) with [nonlinear
solvers](#nonlinear_solver) that contain [forms](#form) describing the weak-forms of the equations to be solved for the fields.  In addition
relevant [coefficients](#coefficient) can be included in a system as well as [functionals](#functional) for diagnostic output and
system-wide boundary conditions (e.g. periodic).

Multiple systems can be specified, however, if you want TerraFERMA to solve anything, you will need at least one.  Different systems
can "see" fields and coefficients from the other systems however only fields specified within a particular system can be solved for
within the nonlinear solvers of that system.  If one system depends on the field values from another system then order matters.
TerraFERMA respects the order in which systems are described in the options file.  If two systems are coupled together then it is
possible to iterate between them using a Picard-type scheme by setting options available under `/nonlinear_systems`.   It is generally better to describe
fields that are strongly coupled together within a single system as this allows the use of the better convergence properties of Newton nonlinear solvers.

A system requires a valid (one described under `/geometry`) mesh name and a unique global [ufl symbol](#ufl_symbol) be specified.

### field

A *field* describes a prognostic variable that needs to be solved for.  It describes a [DOLFIN function](#function) and, if multiple
fields are described within a single system, is a subfunction of a larger system mixed function.

A field needs a unique global [ufl symbol](#ufl_symbol), a rank (scalar, vector or tensor), an element to describe its function
space, and an initial condition (if solving a steady problem this is still required as an initial guess for the nonlinear solver).
Additionally a field may describe relevant boundary conditions or reference points as well as post-solve modifications like zero
points and caps.  To be able to interrogate a field in the output it is also necessary to activate diagnostic options, such as
[visualization](#visualization), [detectors](#detectors), [steady state monitoring](#steady-state) and [statistics](#statistics).

### coefficient

A *coefficient* describes a variable that is either set by the user or determined from other fields and coefficients and does not
need to be solved for.  It can be either a DOLFIN [expression](#expression), [constant](#constant) or [function](#function) type.

All coefficients needs a unique global [ufl symbol](#ufl_symbol), a rank (scalar, vector or tensor) and a value.  Constant
coefficients (of any type) can be simply specified as fixed value floats.  Spatially or temporally varying coefficients (of
expression or function type) can be specified using either a python or a C++ interface.  Using the C++ interface also allows a
coefficient to depend on other fields or coefficients.

Coefficients of either expression or function type additionally require an element to be specified.  Values at arbitrary points will
be interpolated from the nodal values using this element (if you wish to have coefficients evaluated at the integration
points then either describe it directly in the [forms](#form) or use a Quadrature element).  Furthermore, if using a function coefficient a full function space will
be built for the coefficient and its values stored in a vector.  In this case it is necessary for the coefficient to be used in the
[forms](#form) describing the equations or functionals.

As with [fields](#field), diagnostics must be activated in order to interrogate the output from coefficients.

### nonlinear_solver

A *nonlinear solver* in TerraFERMA includes both the [weak forms](#form) of the equations and a description of the method used to
solve them.  This assumes that the problem is nonlinear but can easily be used for linear problems (which should only require a single nonlinear
solver iteration).  A nonlinear solver can either be a PETSc [SNES](#snes) Newton solver (most commonly used) or an internal Picard
iteration (useful for debugging).

The way the equations are described differs depending on the type of nonlinear solver.  For SNES we specify the [weak forms](#form) of, at
least, the residual (linear form) and the Jacobian (bilinear form, normally the automatic derivative of the residual) while for a Picard iteration we describe a linearized set of
bilinear and linear [weak forms](#form) as well as that of the residual (normally just the action of the bilinear form on the
solution minus the linear form).  

Aside from the equations, all nonlinear solvers require tolerances below which the norm of the nonlinear residual should be
minimized, the maximum number of iterations it may take to do this and a description of the [linear solver](#linear_solver) that
should be used on the bilinear [form](#form) at each iteration.  By default all nonlinear solvers are assembled and solved within
the timeloop (`in_timeloop`, this exists even for steady problems but only does a single iteration).  It is possible to switch this to solve at the
start of the simulation (`at_start`, useful for steady fields in time dependent problems), only with diagnostic output
(`with_diagnostics`, useful for fields that
are only needed as diagnostic output) or never (`never`, mostly used for checkpointing purposes with solvers that were originally solved at
the start).  Only nonlinear solvers solved within the timeloop contribute to the global nonlinear residual of all the systems.

Multiple nonlinear solvers can be set per system.  This can be useful when solving systems that are challenging to converge and
require some initial solve of approximate equations to improve the behaviour of subsequent solves.  If multiple nonlinear solvers
are specified within a system and are solved in the same location (e.g. `in_timeloop`, `at_start`, `with_diagnostics`) then order matters.  TerraFERMA respects the order in which solvers are
specified in the options file.  Additionally, if multiple solvers are solved in the timeloop then the final one is used in the
global nonlinear residual of all the systems.

### form

The *form* options allow you to specify the weak form of various components of the equations using the Unified Form Language
([UFL](#ufl)) from FEniCS.  These can either be linear (e.g. the residual of the equations, which assembles into a vector) or bilinear (e.g. the Jacobian of the
residual, which assembles into a matrix).

The forms can use the values of any field or coefficient described anywhere in the options file(hence some care must be taken when
assigning [ufl symbols](#ufl_symbol) to objects) but can only access the test and
trial spaces of (and therefore should only describe the solution of) fields from the [system](#system) which the forms fall under.  The form
itself also requires a [ufl symbol](#ufl_symbol), however this need only be unique within the [nonlinear solver](#nonlinear_solver)
that the form belongs to (and not conflict with any of the system, field or coefficient ufl symbols).

Forms are order dependent within a [nonlinear solver](#nonlinear_solver).  Each form within the solver has access to what was
written in the previous forms of that solver.  This can be particularly useful if, for instance, you are deriving the Jacobian by
taking the derivative of the residual.  In addition all forms can access the [UFL](#ufl) specified within global parameters
(`/global_parameters/ufl`).

### functional

A *functional* is a special class of [form](#form) that must return a scalar value (i.e. is not tested by any test function).  This
is used in diagnostic output and any functionals specified are written to the [statistics](#statistics) file. Functionals also
require a [ufl symbol](#ufl_symbol), which need not be unique (except that it should not conflict with those of systems, fields or coefficients).

### ufl_symbol

A *ufl symbol* is a character or string assigned to a [systems](#system), [fields](#field) and [coefficients](#coefficient) so that
they can be identified within the [forms](#form) and [functionals](#functional).  In addition, [forms](#form) and
[functionals](#functionals) are assigned ufl symbols so that the relevant final calculation can be extracted from the [UFL](#ufl)
describing the form or functional.

ufl symbols are marked as: 
* `global`

    these need to be unique across the entire options file

* `solver`

    these need to be unique within a [nonlinear solver](#nonlinear_solver) and not conflict with any [system](#system),
[field](#field) or [coefficient](#coefficient) ufl symbols

* `functional`

    these do not need to be unique but must not conflict with any [system](#system), [field](#field) or [coefficient](#coefficient)
ufl symbols

The values of [system](#system), [field](#field) and [coefficient](#coefficient) variables can be accessed at different time-levels
within [forms](#form) and [functionals](#functional) using two
automatically generated suffixes (TerraFERMA currently uses a two-level time-stepping scheme):

* `<ufl_symbol>_n`

    The `_n` suffix indicates the previous time-level of the system, field or coefficient with ufl symbol `<ufl_symbol>`.

* `<ufl_symbol>_i`

    The `_i` suffix always points to the latest values the system, field or coefficient with ufl symbol `<ufl_symbol>`, e.g. within a
[nonlinear solver](#nonlinear_solver) `<ufl_symbol>_i` will always contain the values of the latest iteration.

In addition to the different time-level discriminating symbols above, [system](#system) and [field](#field) ufl symbols are also
generated with the following suffixes:

* `<ufl_symbol>_t`

    The `_t` suffix accesses the test function of the system or field with ufl symbol `<ufl_symbol>`.  These are required when
describing any linear [form](#form).

* `<ufl_symbol>_a`

    The `_a` suffix indicates the trial (or ansatz) function of the system or field with ufl symbol `<ufl_symbol>`.  These may be
required when describing a bilinear [form](#form).

* `<ufl_symbol>_e`

    The `_e` suffix indicates the element of the system or field with ufl symbol `<ufl_symbol>`.  This can be useful when trying to
use certain [UFL](#ufl) functions.

Bear in mind that for symbols not to conflict with each other they must also not conflict with any of the automatically generated
suffixes.  It is therefore best to avoid these suffixes when assigning ufl symbols to objects.  TerraFERMA performs some
preprocessing checks to test for conflicts before building.

### linear_solver

### iterative_method

### preconditioner

### diagnostics

### statistics

### detectors

### convergence

### visualization

### buckettools

## Dependencies

TerraFERMA inherits most of its functionality from underlying libraries but adds a
layer of control and guidance to manage and test multiphysics problems in a reproduceable manner.  As such most of the syntax of TerraFERMA is also inherited with some additional terms describing the
common interface TerraFERMA imposes.

In the following sections we briefly summarize some of this syntax however some familiarity with the underlying libraries is beneficial.  Extensive
documentation for each of the principal dependencies can be found here:

* [PETSc](https://www.mcs.anl.gov/petsc)
* [FEniCS](http://fenicsproject.org)
* [SPuD](https://www.imperial.ac.uk/engineering/departments/earth-science/research/research-groups/amcg/software/spud/)

### PETSc

* KSP - Krylov Subspace Methods

* PC - Preconditioners

* SNES - Scalable Nonlinear Equations Solvers

### FEniCS

* UFL - Unified Form Language

* FFC - Fast Form Compiler

* DOLFIN - 

* Function - 

* Expression

* Constant



### SPuD

* schema

* diamond


# Cookbook

# Options

Prototype schema documentation is provided [here](https://github.com/TerraFERMA/schema-documentation/blob/master/terraferma_options.md).

