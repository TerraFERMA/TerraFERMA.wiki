[TerraFERMA Home](http://terraferma.github.io) | [Wiki Home](Home)

Our primary development and production systems run Ubuntu, however, we aim to support a number of other platforms.  "Supported" here means that we
maintain a buildbot on a virtual machine with that operating system and test that it builds (from a clean installation) and
successfully runs and passes all of our short tests.  In addition we test that our benchmarking suite builds on some of these but, as these take
significantly longer to run, we do not currently test these run on all platforms (instead a sub-set are tested weekly on Ubuntu).

Our list of support platforms currently includes (with links to the relevant buildbot queues):

* Linux - [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (32 bit) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_32bit)
* Linux - [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (64 bit) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_64bit)
* Linux - [Ubuntu 14.04LTS](http://releases.ubuntu.com/14.04/) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master)
* Linux - [CentOS 5.10](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS5.10) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-centos5.10_64bit), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-centos5.10_64bit-testdorsal)
* Linux - [CentOS 6.2](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.2) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-centos6.2_64bit), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-centos6.2_64bit-testdorsal)
* Linux - [CentOS 6.5](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.5) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-centos6.5_64bit), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-centos6.5_64bit-testdorsal)
* Mac - [OS X 10.7](http://store.apple.com/us/product/D6106Z/A/os-x-lion) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-mingus), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-mingus-testdorsal)

Note that the Mac OS X 10.7 builder is run on a laptop so frequently shows failures do to unexpected termination of the installation and testing process.


