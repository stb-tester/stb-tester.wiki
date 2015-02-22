all: \
  images/jenkins/stb-tester-setup.png \
  images/stb-tester-setup.png

%.png: %.svg
	inkscape -f $< -e $@
