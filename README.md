# Godot Engine 4.8 para KebianOS

Este repositorio contiene el empaquetado Debian de **Godot Engine 4.8 con soporte .NET/C#**, destinado a KebianOS. No es el repositorio fuente oficial de Godot; consulta [godotengine.org](https://godotengine.org/) para el proyecto original y su documentación.

El paquete Debian se llama `godot-engine-dotnet`, está declarado para `amd64` y depende de `dotnet-sdk-10.0`. El paquete instala el editor y sus archivos bajo `/usr/lib/godot-engine-dotnet/` y añade el acceso de escritorio.

## Estado del árbol fuente

Las reglas de empaquetado esperan un directorio `godot/` con el contenido preconstruido del motor, y el `Makefile` también intenta copiar `data/`. **Esos directorios no están presentes en el árbol Git publicado actualmente**, por lo que una compilación limpia desde un clon no está completa ni es reproducible todavía.

Una vez que se incorpore el contenido requerido, la receta prevista es `make` (usa `debuild` para crear el paquete). Antes de publicar una versión, documenta el origen exacto del binario, su versión, arquitectura, checksum y licencia; el empaquetado actual no compila Godot desde su código fuente.

## Licencias

El repositorio incluye `LICENSE.txt` y `COPYRIGHT.txt`. Respeta esos avisos y los términos de las dependencias y del motor al redistribuir el paquete.
