[TerraFERMA Home](http://terraferma.github.io) | [Wiki Home](Home)

Our primary development and production systems run Ubuntu, however, we aim to support a number of other platforms.  "Supported" here means that we
maintain a buildbot on a virtual machine with that operating system and test that it builds (from a clean installation) and
successfully runs and passes all of our short tests.  In addition we test that our benchmarking suite builds on some of these but, as these take
significantly longer to run, we do not currently test these run on all platforms (instead a sub-set are tested weekly on Ubuntu).

Our list of support platforms currently includes (with links to the relevant buildbot queues):


        |      |: buildbot :|: benchmarks
Linux   | [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (32 bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_32bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_32bit) | 

* Linux - [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (32 bit) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_32bit) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_32bit "last build status")
* Linux - [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (64 bit) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_64bit) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-ubuntu12.04_64bit "last build status")
* Linux - [Ubuntu 14.04LTS](http://releases.ubuntu.com/14.04/) -
* [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-ubuntu14.04_64bit) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-ubuntu14.04_64bit "last build status"), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-ubuntu14.04_64bit) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_master-ubuntu14.04_64bit "last build status")
* Linux - [CentOS 5.11](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS5.11) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-centos5.11_64bit) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-centos5.11_64bit "last build status"), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-centos5.11_64bit-testdorsal) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_master-centos5.11_64bit-testdorsal "last build status")
* Linux - [CentOS 6.6](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.6) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-centos6.6_64bit) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-centos6.6_64bit "last build status"), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-centos6.6_64bit-testdorsal) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_master-centos6.6_64bit-testdorsal "last build status")
* Mac - [OS X 10.7](http://store.apple.com/us/product/D6106Z/A/os-x-lion) - [buildbot](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamaster-mingus) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamaster-mingus "last build status"), [benchmarks](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_master-mingus-testdorsal) ![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_master-mingus-testdorsal "last build status")

Note that the Mac OS X 10.7 builder is run on a laptop so frequently shows failures do to unexpected termination of the installation and testing process.


