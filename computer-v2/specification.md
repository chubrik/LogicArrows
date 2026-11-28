# Structure and Specifications
💻 [Computer v1](../computer-v1/specification.md) | **Computer v2** &nbsp;&nbsp;&nbsp;
🌐 **English** | [Русский](../ru/computer-v2/specification.md)
<br><br>

The computer consists of a processor, RAM, input/output devices, and a set of programs.
Main characteristics:
- 8-bit architecture, processor with 4 registers and flags.
- Up to 32 KB of RAM with integrated video memory and ports.
- Input/output: keyboard, color display, terminal, and digital indicator.
- Own assembly language (see [Programming](programming.md)).
- Loading programs from special diskettes.
<br><br><br>


## Processor
The processor consists of an instruction pointer `IP`, an instruction register `IR`, an interpreter,
free registers `A` `B` `C` `D`, flags `Z` `S` `C` `O`, a multifunctional adder, a bit shifter, and
other small mechanisms.

The processor reads an instruction from RAM at the address stored in `IP`. The instruction goes into
`IR`, initiating the execution of a particular operation. During the operation, there is interaction
with registers and flags. After that, `IP` is incremented and the process repeats. For more details,
see [Programming](programming.md).

<img src="img/cpu.jpg" width="50%" alt="Processor">
<br><br>


## RAM
The computer’s memory is up to 32 KB of RAM. The unit of stored information is one byte. Since the
processor’s 8-bit address can only access 256 RAM addresses, there is a memory bank switching
system. The banks are numbered from 1 to 255 and are connected to the address range `80...FF` by
writing the bank number to port `3F`. In the 1 KB RAM, only the low 3 bits of the number count, and
the banks are numbered from 1 to 7. Bank #0 does not exist: the number `0` as an exception connects
bank #1, which is also connected by default while nothing has been written to port `3F`.

The address range `00...7F` is not a bank: it is the common part of the memory, and it is fixed
permanently. Thus, the RAM in its maximum configuration consists of the common part and 255 banks
of 128 bytes each — exactly 32 KB in total. Unlike other ports, bank switching is only possible
programmatically: writing to port `3F` during diskette loading does not switch the bank.

Port `3E` has a dual purpose. When read, it serves as the input port. When written, it connects one
or several output devices at the same time (see below).

<table>
  <thead>
    <tr>
      <td width="50%">
        <img src="img/ram-1k.jpg" alt="RAM 1 KB"><br>
        <b>RAM 1 KB</b>
      </td>
      <td>
        <img src="img/ram-32k.jpg" alt="RAM 32 KB"><br>
        <b>RAM 32 KB</b>
      </td>
    </tr>
  </thead>
</table>
<br>


## Keyboard
A full-format keyboard, similar to a real PC. It has Latin and Cyrillic layouts, single and
permanent upper case, and an indicator that suggests when the next character can be entered.

After entering any character, its code can be read by the program from port `3E`. After reading, the
port is automatically reset to allow for the detection of repeated input. The character codes
correspond to the [`cp1251`](https://en.wikipedia.org/wiki/Windows-1251) encoding. The keys `←` `↑`
`→` `↓` `Enter` correspond to the codes `11` `12` `13` `14` `0A`.

<img src="img/keyboard.jpg" width="70%" alt="Keyboard">
<br><br>


## Display
To connect the output to the display, you need to write a value to port `3E` with bits 5 and 4 equal
to `01` for monochrome mode or `11` for color mode. In monochrome mode, the display uses the memory
range `40...5F`, and in color mode `40...7F`. The correspondence of addresses to different parts of
the display is shown below. Sending data to these addresses results in the appearance of
corresponding pixels on the display.

When connecting, disconnecting, or switching the mode via port `3E`, the current image on the
display is preserved, but the effect of subsequent writes to the screen memory area changes. The
display can be connected not only programmatically, but also directly during diskette loading, which
makes it possible to show a startup splash image on the display.

<img src="img/display.jpg" width="50%" alt="Display">
<br><br>


## Terminal
The terminal size is 12×4 characters with the possibility of expansion to any size. It has a movable
cursor in the bottom row where various characters can be displayed. The other rows are history and
gradually scroll up. It supports the commands `\a` `\b` `\t` `\n` `\v` `\f` `\r` `delete` and cursor
movement with arrow keys.

To connect the output to the terminal, you need to write a value with bit 0 set to port `3E`. Then,
each byte sent to address `3C` is output to the terminal as a character in the
[`cp1251`](https://en.wikipedia.org/wiki/Windows-1251) encoding. Bytes sent to address `3D`
accumulate up to six, after which they are output to the terminal all at once as one graphic
character.

<img src="img/terminal.jpg" width="50%" alt="Terminal">
<br><br>


## Digital Indicator
It consists of five decimal digits and has two operating modes: unsigned with a range of `0...65535`
and signed with a range of `−32768...+32767`. To connect the output to the digital indicator, you
need to write a value to port `3E` with bits 3 and 2 equal to `01` for unsigned mode or `11` for
signed mode. Then, each byte sent to address `3A` is converted to decimal format and output to the
digital indicator. A byte sent to address `3B` is converted to decimal format with multiplication by
256.

<img src="img/digits.jpg" width="30%" alt="Digital Indicator">
