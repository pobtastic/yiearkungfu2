Yie Ar Kung Fu 2 disassembly
============================

A disassembly of the [Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum)
version of [Yie Ar Kung Fu 2](https://en.wikipedia.org/wiki/Yie_Ar_Kung-Fu_II), created
using [SkoolKit](https://skoolkit.ca).

Decide which number base you prefer and then click the corresponding link below
to browse the latest release:

* [Yie Ar Kung Fu 2 disassembly](https://pobtastic.github.io/yiearkungfu2/) (hexadecimal; mirror [here](https://skoolkit.arcadegeek.co.uk/yiearkungfu2/))
* [Yie Ar Kung Fu 2 disassembly](https://pobtastic.github.io/yiearkungfu2/dec/) (decimal; mirror [here](https://skoolkit.arcadegeek.co.uk/yiearkungfu2/dec/))

To build the current development version of the disassembly, first obtain
[SkoolKit](https://github.com/skoolkid/skoolkit). Then:

    $ skool2html.py -H sources/yak2.skool

This builds the hexadecimal version. For decimal, use `-D` instead of `-H`.

To build an assembly language source file that can be fed to an assembler:

    $ skool2asm.py -H sources/yak2.skool > yak2.asm

Disclaimer
----------

You will need to own the original game in order to disassemble the game code.

1986 [Imagine Software, Konami](https://en.wikipedia.org/wiki/Imagine_Software)
