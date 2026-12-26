all: deb

deb: clean
	mkdir -p build
	cp -r debian godot.desktop data/. logo.svg LICENSE.txt COPYRIGHT.txt build
	cd build && debuild -b -us -uc -Zxz -z9 -j$$(nproc)
	mkdir -p deb
	mv *.deb *.changes *.buildinfo *.build deb

clean:
	rm -rf deb/*.deb deb/*.changes deb/*.buildinfo deb/*.build build

purge: clean
	rm -rf build

.PHONY: all clean deb

