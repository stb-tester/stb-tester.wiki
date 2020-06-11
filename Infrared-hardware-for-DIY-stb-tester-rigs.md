Experience reports of infrared hardware used with stb-tester.
If you have worked with hardware not on this list, please edit this wiki page
or post the details to the [mailing list](mailto:stb-tester@googlegroups.com).

RedRat3-II
----------

**!!! Discontinued in 2017 !!!**

The [RedRat3-II] is a USB infrared receiver and emitter. We recommend the
RedRat3-II for recording your remote control's infrared protocol, and for test
rigs with a single system-under-test. For large test rigs we recommend the
RedRat irNetBox instead.

**Driver:** Open source driver present in the Linux kernel since v3.3.
The driver in earlier versions of the Linux kernel does not work at all.

**Cost:** £70.

**Configuration:** The RedRat3-II uses [LIRC], the Linux Infrared Remote
Control system. For instructions see [[How to configure LIRC]].

To connect more than one LIRC-based infrared emitter (to test multiple devices
from the same PC, or to run *stbt record* with a physical infrared receiver as
well as an infrared emitter) see
[[How to use multiple LIRC infra-red transceivers]].

For additional help see RedRat's own [LIRC instructions], but *do not* follow
the instructions for building & installing the driver yourself, unless you
really know what you are doing. Instead use a Linux distribution with kernel
v3.3 or newer. Note that Ubuntu 12.04 has kernel v3.2, which isn't new enough.
Ubuntu 12.10 is OK (kernel v3.5).

RedRat irNetBox
---------------

The [RedRat irNetBox] is a rack-mountable network-controlled infrared emitter
with 16 independent infrared outputs. We recommend the RedRat irNetBox for
large test rigs.

**Driver:** Not applicable.

**Cost:** £650. Has 16 outputs.

**Configuration:** Use the RedRat [Signal Database utility] to record (using a
RedRat3-II) your remote control's infrared protocol, and export the
configuration in irNetBox format. The RedRat Signal Database utility requires
Windows.

Then use the following configuration in your [stb-tester config file], where
*address* is the IP address or hostname of the irNetBox on your network,
*output* is the infrared output to use (a number between 1 and 16), and
*path/to/irnetbox.conf* is the file you exported from the RedRat Signal
Database utility.

    [global]
    control = irnetbox:address:output:path/to/irnetbox.conf

The irNetBox only allows a single TCP connection at a time, which causes
contention if you are testing several set-top boxes at the same time.
stb-tester provides [irnetbox-proxy], a program that behaves like a real
irNetBox (except that it does allow multiple client connections simultaneously)
and forwards requests on to a real irNetBox over a single TCP connection. Use
*irnetbox-proxy --help* for details.

IguanaWorks USB IR Transceiver
------------------------------

Users report that the [IguanaWorks USB IR Transceiver] works well.

**Driver:** Open source user-space driver.

**Cost:** US$40. Has 2 outputs.

**Configuration:** Follow [IguanaWorks's instructions] to install the
IguanaWorks daemon and user-space driver, and to build LIRC with support for
the IguanaIR. On newer kernels (>=3.6) disable the in-kernel driver (see
[ticket 297](http://iguanaworks.net/projects/IguanaIR/ticket/297),
[ticket 285](http://iguanaworks.net/projects/IguanaIR/ticket/285)). Finally,
configure stb-tester to use LIRC (see [[How to configure LIRC]]).

RedRat X
--------

From version 31 stb-tester also supports the [RedRat-X] IR blaster. The RedRat-X has a total of 4 IR outputs and is ideal for smaller test rigs. It has both USB and ethernet connectivity but stb-tester only supports the ethernet interface.

**Driver:** N/A

**Cost:** ~US$380

**Configuration:** Same as for the RedRat irNetBox


[RedRat3-II]: http://www.redrat.co.uk/products/index.html
[LIRC]: http://www.lirc.org
[LIRC instructions]: http://www.redrat.co.uk/software/linux/RR-LIRC.html
[RedRat irNetBox]: http://www.redrat.co.uk/products/irnetbox.html
[Signal Database utility]: http://www.redrat.co.uk/software/SignalDBUtil/index.html
[stb-tester config file]: https://github.com/stb-tester/stb-tester/blob/master/docs/stbt.1.rst#configuration
[irnetbox-proxy]: https://github.com/stb-tester/stb-tester/blob/master/irnetbox-proxy
[IguanaWorks USB IR Transceiver]: http://iguanaworks.net/products/usb-ir-transceiver/
[IguanaWorks's instructions]: http://iguanaworks.net/projects/IguanaIR/wiki/GettingStarted
[RedRat-X]: https://www.redrat.co.uk/products/redrat-x/
