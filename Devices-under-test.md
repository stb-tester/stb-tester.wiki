### Remote control

| Device              | Control                                                      |
|---------------------|--------------------------------------------------------------|
| [XBox 360]          | lirc http://lirc.sourceforge.net/remotes/microsoft/Xbox360   | 
| [XBox ONE]          | lirc http://forum.kodi.tv/showthread.php?tid=190487          |
| [Playstation 3]     | Bluetooth, can use [ONE FOR ALL Smart Control PS3] with lirc |
| [Playstation 4]     | Bluetooth, [HDMI CEC], possibly [GIMX]?                      |
| [Amazon Fire TV]    | Bluetooth, USB (Maybe try https://flirc.tv/more/flirc-usb with lirc), [adb] (https://developer.amazon.com/public/solutions/devices/fire-tv/docs/connecting-adb-over-network). |
| [Now TV]            | lirc, ([roku.lircd.conf]) or HTTP with `control=roku:<hostname>` |
| [Roku]              | lirc ([roku.lircd.conf]) or HTTP with `control=roku:<hostname>` |
| Freesat STB (humax) | lirc?                                                        |
| Freeviewplay STB (Humax) | lirc?                                                   |
| [YouView (Humax)]   | lirc                                                         |
| Sony Android TV     | lirc                                                         |
| Samsung TV          | lirc or TCP with `control=samsung:<hostname>`                |
| Windows 10          | ? Maybe Windows has something like uinput?                   |

[XBox 360]: http://www.xbox.com/en-GB/xbox-360
[XBox ONE]: http://www.xbox.com/en-GB/xbox-one
[Playstation 3]: https://www.playstation.com/en-gb/explore/ps3/
[Playstation 4]: https://www.playstation.com/en-gb/explore/ps4/
[Amazon Fire TV]: http://www.amazon.com/Amazon-DV83YW-Fire-TV/dp/B00U3FPN4U
[Now TV]: http://www.nowtv.com/box
[Roku]: https://www.roku.com/en-gb/
[YouView (Humax)]: http://www.humaxdigital.com/uk/products/product.php?gid=550
[roku.lircd.conf]: https://github.com/stb-tester/stb-tester-test-pack/blob/427da99/config/remote-control/roku.lircd.conf
[ONE FOR ALL Smart Control PS3]: http://www.oneforall.co.uk/urc7965-smartcontrol-ps3.html
[GIMX]: http://gimx.fr
[adb]: http://stackoverflow.com/questions/7789826/adb-shell-input-events
[HDMI CEC]: https://github.com/stb-tester/stb-tester/pull/378