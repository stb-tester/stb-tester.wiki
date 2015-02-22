all: images/stb-tester-setup.png

%.png: %.svg
	inkscape -f $< -e $@
