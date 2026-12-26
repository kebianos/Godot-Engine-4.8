all: deb

deb: clean
	mkdir -p build
	cp -r debian godot.desktop data/. logo.svg LICENSE.txt COPYRIGHT.txt build
	cd build && debuild -b -us -uc -Zxz -z9 -j$$(nproc)

clean:
	rm -rf *.deb *.changes *.changesinfo *.build build

purge: clean
	rm -rf build

.PHONY: all clean deb

