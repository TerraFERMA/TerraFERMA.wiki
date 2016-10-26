<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
[TerraFERMA Home](http://terraferma.github.io) | [Wiki Home](Home)

- [Desktops](#desktops)
- [Clusters](#clusters)
  - [Raijin](#raijin)
  - [Yeti](#yeti)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->



# Desktops

Our primary development and production systems run Ubuntu, however, we aim to support a number of other platforms.  "Supported" here means that we
maintain a buildbot on a virtual machine with that operating system and test that it builds (from a clean installation) and
successfully runs and passes all of our short tests.  In addition we test that our benchmarking suite builds on some of these but, as these take
significantly longer to run, we do not currently test these run on all platforms (instead a sub-set are tested weekly on Ubuntu).

Our list of support platforms currently includes (with links to the relevant buildbot queues):

|         |      |  buildbot  |  benchmarks  |
|---------|------|:----------:|:------------:|
| Linux   | [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (32 bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-ubuntu12.04_32bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-ubuntu12.04_32bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-ubuntu12.04_32bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-ubuntu12.04_32bit-testdorsal) |
| Linux   | [Ubuntu 12.04LTS](http://releases.ubuntu.com/12.04/) (64 bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-ubuntu12.04_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-ubuntu12.04_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-ubuntu12.04_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-ubuntu12.04_64bit-testdorsal) |
| Linux   | [Ubuntu 14.04LTS](http://releases.ubuntu.com/14.04/) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-ubuntu14.04_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-ubuntu14.04_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-ubuntu14.04_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-ubuntu14.04_64bit-testdorsal) |
| Linux   | [Ubuntu 16.04LTS](http://releases.ubuntu.com/16.04/) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-ubuntu16.04_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-ubuntu16.04_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-ubuntu16.04_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-ubuntu16.04_64bit-testdorsal) |
| Linux | [CentOS 5.11](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS5.11) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-centos5.11_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-centos5.11_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-centos5.11_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-centos5.11_64bit-testdorsal) |
| Linux | [CentOS 6.6](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.6) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-centos6.6_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-centos6.6_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-centos6.6_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-centos6.6_64bit-testdorsal) |
| Linux | [CentOS 6.7](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.7) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-centos6.7_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-centos6.7_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-centos6.7_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-centos6.7_64bit-testdorsal) |
| Linux | [CentOS 7](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS7) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-centos7_64bit "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-centos7_64bit) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-centos7_64bit-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-centos7_64bit-testdorsal) |
| Mac   | [OS X 10.10](https://en.wikipedia.org/wiki/OS_X_Yosemite) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-sgt_openhouse "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-sgt_openhouse) |  [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-sgt_openhouse-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-sgt_openhouse-testdorsal) |
| Mac   | [OS X 10.11](https://en.wikipedia.org/wiki/OS_X_El_Capitan) | [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Dorsal-tferma_dorsal_tfermamasternew-mingus "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Dorsal-tferma_dorsal_tfermamasternew-mingus) |  [![(unknown status)](http://sreabhan.ldeo.columbia.edu:8010/png?builder=Benchmarks-tferma_benchmarks_masternew-mingus-testdorsal "last build status")](http://sreabhan.ldeo.columbia.edu:8010/waterfall?show=Benchmarks-tferma_benchmarks_masternew-mingus-testdorsal) |

Note that the Mac OS X 10.11 builder is run on a laptop so frequently shows failures due to unexpected termination of the installation and testing process.

# Clusters

We don't continuously test on any clusters so don't technically support any, however we are running our own simulations on a number of systems.

## Raijin

[Raijin](http://nci.org.au/systems-services/national-facility/peak-system/raijin/) uses [RHEL
6](https://access.redhat.com/documentation/en-US/Red_Hat_Enterprise_Linux/6/) and can build TerraFERMA using
[Dorsal](Installation#dorsal) almost identically to our [CentOS 6.6](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.6)
[supported
platform](#desktops).  The few tweaks necessary on Raijin are available in the `tferma-master-raijin` branch of Dorsal:

````
git clone -b tferma-master-raijin git@bitbucket.org:tferma/dorsal.git
````

## Yeti

[Yeti](https://wikis.cuit.columbia.edu/confluence/display/rcs/Yeti+HPC+Cluster+User+Documentation) uses [RHEL
6](https://access.redhat.com/documentation/en-US/Red_Hat_Enterprise_Linux/6/) and can build TerraFERMA using
[Dorsal](Installation#dorsal) almost identically to our [CentOS 6.6](http://wiki.centos.org/Manuals/ReleaseNotes/CentOS6.6)
[supported
platform](#desktops).  The few tweaks necessary on Yeti are available in the `tferma-master-yeti` branch of Dorsal:

````
git clone -b tferma-master-yeti git@bitbucket.org:tferma/dorsal.git
````
