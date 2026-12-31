PREFIX ?= /usr
DESTDIR ?=

BIN_NAME = Godot_v4.8-stable_mono_linux.x86_64

all:
	# Binarios precompilados

clean:
	# Nada que limpiar

install:
	# 1. Crear directorios de destino
	install -d $(DESTDIR)$(PREFIX)/lib/godot-dotnet
	install -d $(DESTDIR)$(PREFIX)/bin
	install -d $(DESTDIR)$(PREFIX)/share/applications
	install -d $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps

	# 2. Copiar el ejecutable (755) y la carpeta GodotSharp
	install -m 755 $(BIN_NAME) $(DESTDIR)$(PREFIX)/lib/godot-dotnet/$(BIN_NAME)
	cp -r GodotSharp $(DESTDIR)$(PREFIX)/lib/godot-dotnet/

	# 3. Crear el enlace simbólico en /usr/bin
	ln -sf ../lib/godot-dotnet/$(BIN_NAME) $(DESTDIR)$(PREFIX)/bin/godot-dotnet

	# 4. Copiar el lanzador .desktop y el ícono SVG
	install -m 644 godot.desktop $(DESTDIR)$(PREFIX)/share/applications/
	install -m 644 logo.svg $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/godot.svg
