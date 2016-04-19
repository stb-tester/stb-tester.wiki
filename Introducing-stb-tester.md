stb-tester is an open-source system for automated
testing of set-top boxes and similar devices.

stb-tester is a collection of small[1] command-line tools:

**stbt record** will record a test case by listening for remote-control
keypresses, taking screenshots from the set-top box as it goes. You then
(manually) crop the screenshots to the region of interest, and (optionally)
edit the generated test script, which will look something like this:

    press("MENU")
    wait_for_match("Menu.png")
    press("RIGHT")
    wait_for_match("Settings.png")

**stbt run** will play back the given test script, returning an exit status of
success or failure for easy integration with your test reporting system.

Watch us record and play back a test script in [this 3 minute video](https://vimeo.com/47773636).

Modularity
----------

stb-tester is written on top of [GStreamer](http://gstreamer.freedesktop.org),
a library of media-handling components.

We use video-capture hardware with video-for-linux drivers, using GStreamer's
*v4l2src* source element. You could equally use the *ximagesrc* GStreamer
element to grab video from an X11 window running a VM, or the *tcpclientsrc*
element to receive video streamed over the network (perhaps from a custom
framebuffer source element[2] installed on the system under test).

Even the TV signal into the set-top box can be controlled via the GStreamer
pipeline: We are writing a
[GStreamer element for DekTec DVB modulators](https://github.com/wmanley/gst-dektec).

stb-tester's image matching uses the [OpenCV](http://opencv.willowgarage.com)
computer vision library.

stb-tester's image matching isn't quite real-time: on our hardware it manages
5-6 frames per second. stb-tester uses a GStreamer *queue* element that can be
configured to drop frames so that the test runs in real time, or to queue up
every single frame when the test demands it (e.g. for measuring animation
smoothness[3]).

To control the set-top box stb-tester supports hardware infra-red emitters via
[LIRC](http://www.lirc.org) (Linux Infrared Remote Control), and the
network-controlled RedRat
[irNetBox](http://www.redrat.co.uk/products/irnetbox.html). We have also
written a custom TCP-based "virtual remote" for controlling set-top boxes
instrumented with the corresponding listener[4].

The test scripts are plain python
---------------------------------

In the video you saw us replace successive calls to *press* with the
convenience function *press_until_match*. You can provide your own such
functions — it's just python!

Keeping separate copies of the same asset for each test script is a maintenance
nightmare: You don't want to re-record all your tests each time the UI team
tweaks the graphics! So pull out the common steps into a separate python
module, and rewrite the script to:

    import preconditions
    preconditions.settings_screen()
    ...

*stbt run* will search for the template image in the directory that contains
the file calling *wait_for_match*, so you can keep all common assets alongside
your *preconditions* module.

Do you want to trigger a power failure from your test scripts? Buy a
network-controlled power supply and write a python library wrapping its HTTP
API[5].

Take control of your test infrastructure
----------------------------------------

The interface to *stbt run* is very simple and Unixy: Run it as a sub-process
from your own test scheduler[6], then collect the exit status and logs
to be processed by your own reporting infrastructure.

Your integration test team can run their test scripts as black box tests, using
video-capture devices and infra-red emitters.

Your UI team can run (a subset of?) the very same tests, with zero hardware
costs, against a VM running the set-top box software: Use a GStreamer X11
source element for video input, and a TCP-based "virtual remote" to drive the
set-top box VM. This is quite a powerful tool to have on every developer's
desk!

Or integrate stb-tester with your build system to run regression tests on every
commit. Even before your release has reached the test team, it has passed a
very high bar!

Stb-tester was initially developed at [YouView TV](http://www.youview.com) and
is now maintained by [Stb-tester.com Ltd](https://stb-tester.com). Stb-tester
is released under the [LGPL](http://www.gnu.org/licenses/lgpl-2.1.html). Learn
more at <https://stb-tester.com>.

***

1. 1400 lines of python code as of release 0.14. stb-tester is essentially an
integration exercise: [GStreamer](http://gstreamer.freedesktop.org),
[OpenCV](http://opencv.willowgarage.com), [LIRC](http://www.lirc.org) and
Video4Linux do all the work.
2. GStreamer already has a [DirectFB](http://directfb.org) sink
element; we have written a
[DirectFB source](https://bugzilla.gnome.org/show_bug.cgi?id=685877).
3. We haven't implemented the infrastructure for test scripts to easily measure
animation smoothness, just yet.
4. We haven't open-sourced our virtual remote, but plan to do so after
re-writing it to use the [LIRC](http://www.lirc.org) protocol.
5. See [stbt power](
https://github.com/drothlis/stb-tester/blob/master/stbt-power).
6. "Test scheduler" sounds fancy but it can be a simple shell script.
