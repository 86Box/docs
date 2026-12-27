|ports| Ports (COM & LPT)
=========================

The **Ports (COM & LPT)** page contains settings related to the emulated machine's I/O ports.

.. note:: The **serial port passthrough** options previously available here are now part of the **Serial Passthrough**, **Named Pipe** and **Virtual Console** :ref:`serial devices <settings/ports:COM1-4>`.

|parallel_ports| Parallel ports
-------------------------------

Internal LPT ECP DMA
^^^^^^^^^^^^^^^^^^^^

ISA DMA channel number to use for the on-board parallel port's Extended Capabilities Port mode. Only available on machines with physical DMA configuration jumpers for an on-board ECP-capable parallel port.

LPT1-4
^^^^^^

The check box (left) enables emulation of the corresponding parallel port. Any ports not provided by the machine's motherboard will be emulated as generic ISA or VLB parallel cards.

.. note:: The LPT4 port is not widely supported. It is located at I/O port 268h.

The dropdown (middle) selects an emulated device to connect to the parallel port. Click |clear| to search for devices by name. The following devices are supported:

* **None:** no device connected.
* **Disney Sound Source:** sound device with a resistor ladder DAC (digital-to-analog converter) and FIFO, supported by many games.
* **LPT DAC / Covox Speech Thing:** sound device with a simple resistor ladder DAC, supported by many games, demos and trackers.
* **Stereo LPT DAC:** stereo version of the **LPT DAC**, using the *Strobe* pin to select the active output channel.
* **FTL Sound Adapter:** enhanced version of the **Stereo LPT DAC**, with additional circuitry for Dungeon Master.
* **SiliconSoft SoundJr:** enhanced version of the **Stereo LPT DAC**, with volume control through the printer control pins.
* **MSound Stereo:** sound device supported by a few Access Software games, such as *Countdown*, *Links* and *Martian Memorandum*.
* **AdLib-on-LPT / Creative Music System-on-LPT / Tandy-on-LPT:** sound devices providing standard ISA sound chips through the parallel interface.

  * Special drivers are required for games and applications to access these sound chips through the parallel port.

* **Generic Text Printer:** simple printer capable of outputting text only.

  * Printed documents are saved as .txt files in the ``printer`` subdirectory found in the emulated machine's directory.

* **Generic ESC/P 2 Dot-Matrix:** EPSON ESC/P 2-compatible printer.

  * Printed pages are saved as .png files in the ``printer`` subdirectory found in the emulated machine's directory.
  * The printer type, paper size and print quality (draft quality uses the dot-matrix font selected by *Draft font* while letter quality uses TrueType fonts) can be configured through the *Configure* button.
  * Use these printer drivers according to the selected printer type for best results:

    * *EX-1000* (in order): EPSON EX-1000, EX-800, FX-286, FX-185, FX-85, JX-80, FX-100+, FX-80+, FX-100, FX-80, HS-80, MX-100 Type III, MX-82 F/T Type III, MX-80 F/T Type III, MX-80 Type III, MX-100, MX-82, MX-80 F/T Type II, MX-80 Type II, MX-80
    * *ESC/P 2*: EPSON LQ-2500
    * *ESC/P (Japanese)*: use for Japanese operating systems and applications

  * If the emulation speed decreases drastically during printing, disable ECP/EPP mode in the emulated machine's BIOS setup.

* **NEC PC-PR201 Printer:** dot-matrix printer for the NEC PC-98 series.

  * Printed pages are saved as .png files in the ``printer`` subdirectory found in the emulated machine's directory.

* **Generic PostScript Printer:** PostScript-compatible printer with PDF output.

  * Printed documents are saved as .ps files in the ``printer`` subdirectory found in the emulated machine's directory. These files are automatically converted to .pdf once printing is completed; this conversion can be disabled by setting *Language* to *Raw* through the *Configure* button.
  * The original .ps files may remain in the directory if PDF conversion fails, or (on Windows x64 hosts) if the included ``gsdll64.dll`` file is missing from the 86Box directory. PDF conversion is not available on Windows ARM hosts.
  * Use the generic PostScript printer driver provided by your operating system; note that generic drivers may support grayscale only.
  * Windows 95 and newer do not have a generic PostScript driver; use the **Apple LaserWriter IIf** driver for grayscale, or the **Apple Color LW 12/660 PS** driver for color.

* **Generic PCL Printer:** HP Printer Command Language-compatible printer.

  * Printed documents are saved as .pcl or .pxl files in the ``printer`` subdirectory found in the emulated machine's directory.
  * The GhostPCL library required to convert output files to .pdf is not included with 86Box due to a license incompatibility. Set *Language* to *Raw* through the *Configure* button to remove the warning displayed on startup.
  * The following PCL standards can be selected through the *Configure* button:

    * *PCL 5e* (enhanced): introduced in 1992 with HP LaserJet 4;
    * *PCL 5c* (color): introduced in 1992 with HP PaintJet 300XL and HP Color LaserJet;
    * *HP-RTL* (Raster Transfer Language): a subset of PCL;
    * *PCL 6* (PXL): introduced in 1995.

* **Micro Solutions BackPack floppy drive:** external floppy disk controller.

  * Drives connected to this controller are configured as :ref:`additional floppy drives <settings/floppycdrom:|floppy_tab| Floppy drives>`, starting with drive 5 if the emulated machine has a single floppy controller.

* **Named Pipe:** create or connect to a named pipe on the host system.

  * The same options as the :ref:`Named Pipe serial device <pipe>` apply here, with an added option for the parallel cable type.
  * The *Unidirectional / LapLink* cable transmits 8-bit and receives 5-bit data, following the simple cross-over wiring supported by many PC-to-PC connection software, including MS-DOS Interlnk, Windows Direct Cable Connection and PLIP.
  * The *Bidirectional* cable transmits and receives 8-bit data with no control/status lines.
  * The *DirectParallel FAST* cable is backwards compatible with the LapLink cable and adds support for faster bidirectional and ECP modes on Windows Direct Cable Connection.
  * The *Raw SPP with handshaking* differs from the *Unidirectional / LapLink* cable in that transmitting a byte requires pulsing the *Strobe* pin, emulating a printer's behavior.

* **File:** write all outgoing data to a file on the host system.

  * Raw data is written to the file, without the document separation and page formatting performed by the **Generic Text Printer**.
  * *Write to the file immediately* flushes the file on every write, which is recommended if an external application is watching it.

* **Loopback Plug:** a parallel plug with pins wired together in a specific manner, for use with diagnostic software.

  * Different wirings can be selected through the *Configure* button.

The *Configure* button (right) opens a new window with settings specific to the selected device, such as the output file format for printers. All devices can be attached and some can be removed or configured without a hard reset of the emulated machine, as long as the port is not claimed by a :ref:`PLIP network device <settings/network:Adapter>`, :doc:`hard disk <hdd>`, :ref:`CD-ROM drive <settings/floppycdrom:|cdrom| CD-ROM drives>` or :ref:`removable disk drive <settings/removable:|mo| |rdisk_tab| |tape| |md| MO / Removable disk / Tape / MD DATA drives>`.

|serial_ports| Serial ports
---------------------------

Serial card
^^^^^^^^^^^

Serial card to emulate for providing any serial ports not present on the machine's motherboard. Only cards supported by the machine's expansion buses will be listed. The following cards are supported:

* **None:** only provide the serial ports present on the machine's motherboard, if any.
* **IBM PC** and **IBM PC/AT** serial cards with a 8250 or 16450 UART.

  * One of these cards is selected by default if **COM1 or COM2** is missing from the motherboard, on machines which can use them: **IBM PC/AT** on 286 and newer machines, or **IBM PC** on older ones.
  * This also applies to existing machines from previous 86Box versions, if any port which is missing from the motherboard was enabled.

* **Generic ISA Serial Adapter (NS16550A)** with a FIFO-equipped UART for faster and more reliable communication on supported operating systems and applications.
* **NEC PC-9861K** for the PC-98 series, which provides the COM2 and COM3 ports. These ports are not available on PC-98 machines without this card.
* **Robotron EC 1834 ASK (K8075.10)** for the :ref:`Robotron EC 1834 <ec1834>`, which provides the COM1 and COM2 ports, the COM3 and COM4 ports, or both pairs, according to the *Adapters* setting.

The *Configure* button opens a new window with settings specific to the selected card.

COM1-4
^^^^^^

The check box (left) enables emulation of the corresponding serial port. Any ports not provided by the machine's motherboard will be provided by the :ref:`serial card selected above <settings/ports:Serial card>`; ports provided by neither cannot be enabled.

The dropdown (middle) selects an emulated device to connect to the serial port. Click |clear| to search for devices by name. The following devices are supported:

* **None:** no device connected.
* **Serial Passthrough:** connect to a serial port on the host system.

  * The host port's parameters (baud rate, parity, data bits and stop bits) are automatically configured to match the emulated port's parameters, unlike in previous 86Box versions which required manual configuration in the passthrough settings.

* **Standard Hayes-compliant Modem:** connect to the Internet through PPP or SLIP dial-up, to Telnet servers or to another emulated machine.

  * See :ref:`hardware/network:Modem` for usage instructions and descriptions of the settings available through the *Configure* button.

  .. _pipe:

* **Named Pipe:** create or connect to a named pipe on the host system.

  * On Windows hosts, *Auto* mode creates or connects to the pipe depending on whether or not it already exists, *Server* mode always creates the pipe and *Client* mode always connects to an existing pipe. The ``\\.\pipe\`` prefix is optional.
  * On Linux and macOS hosts, two pipes are created (adding ``.in`` and ``.out`` suffixes to the *Pipe path*) for bidirectional communication:

    .. list-table::
     :header-rows: 1
     :widths: 63 292 292

     * - Mode
       - ``.in`` pipe function
       - ``.out`` pipe function

     * - Auto
       - Same as Client mode if an application is already reading from this pipe; otherwise, same as Server mode
       - Opposite direction of ``.in`` pipe

     * - Server
       - Write data to emulated machine
       - Read data from emulated machine

     * - Client
       - Read data from emulated machine
       - Write data to emulated machine

  * On Linux and macOS hosts, the *Pipe path* can also point to a character device (such as a pseudoterminal created by the **Virtual Console** device on another emulated machine), in which case the *Auto* and *Client* modes will connect to that device instead.

* **File:** write all outgoing data to a file and/or read incoming data from a file on the host system.

  * If *Append to file if it exists* is unchecked, the outgoing data file is cleared every time the device is connected, including when the emulated machine is started or hard reset.
  * *Write to the file immediately* flushes the file on every write, which is recommended if an external application is watching it.

* **Virtual Console:** connect to a terminal on the host system, in one of multiple modes.

  * On Windows hosts, this device always connects to a Command Prompt window (limited to one per emulated machine). The modes below are only available on Linux and macOS hosts.
  * *Use standard input/output* connects to stdin and stdout, available when starting the machine directly from a terminal through the ``-P``/``--vmpath`` command line option.
  * *Create pseudoterminal* creates a PTY device, connects to it and displays its path when the machine is started.

    * The **Named Pipe** device can be used to connect another machine to this pseudoterminal by specifying its path as the pipe path.

  * *Start terminal emulator* connects to the system's default terminal emulator.

    * On Linux hosts, ``xdg-terminal-exec`` or ``x-terminal-emulator`` is used; if neither of those is available, a suitable terminal is guessed.
    * On macOS hosts, the Apple Terminal app is always used; note that its default settings keep the terminal window open after the port is disconnected.

  * *Run custom command* creates a PTY device, connects to it and executes the configured *Custom command*.

    * The default command (leave blank to restore it) connects to a new GNU Screen session, which runs in the background and can be attached to by running ``screen -r`` on a terminal.
    * Variables ``$PTY`` (path to the PTY device), ``$VMNAME`` (machine :ref:`display name <usage/manager:Machine list>`), ``$PORT`` (emulated port name such as ``COM1``) and ``$PIPECMD`` (command used in *Start terminal emulator* mode) are passed to the command.

* **Loopback Plug:** a serial plug with pins wired together in a null-modem configuration, for use with diagnostic software.
* **FujiNet (BoIP):** connect to a `FujiNet <https://fujinet.online/>`_ Bus-over-IP TCP server.
* **RS-MIDI Sound Module:** output MIDI music to the device selected on the :ref:`Sound page <settings/sound:MIDI Out Device>`, emulating a Roland or Yamaha sound module connected directly to the serial port.

  * *Computer interface* determines the serial bit rate accepted by the module, corresponding to the *PC-1* and *PC-2* switch settings on real modules. The *Any bit rate* option is recommended.

The *Configure* button (right) opens a new window with settings specific to the selected device, such as the host serial port to use for passthrough. All devices can be attached, removed or configured without a hard reset of the emulated machine, as long as the port is not claimed by a :ref:`mouse <settings/input:Mouse>` or :ref:`tablet <settings/input:Tablet>`.

|ports| USB
-----------

.. note:: This tab is only for devices which are permanently part of the machine's configuration. **USB flash drives** do not have to be configured here; they can be plugged and unplugged at any time through the :ref:`status bar <usage/statusbar:|usb_port| USB ports>` or :ref:`Media menu <usage/menubar:Media>`, which also allows for unplugging any other USB devices and moving them between ports.

Card
^^^^

USB host controller card to emulate for adding USB ports. Only cards supported by the machine's expansion buses will be listed.

.. note:: On machines with **on-board USB**, devices are only connected to the card selected here once no more on-board ports are available.

Hub 1-2
^^^^^^^

USB hubs to emulate for adding more USB ports to an existing controller. Each hub takes up one of the controller's ports.

Mass storage
^^^^^^^^^^^^

USB storage device to emulate.

A single device type is currently available, which provides a full SCSI bus (identified as *USB Mass Storage*) allowing for multiple :doc:`hard disks <hdd>`, :ref:`CD-ROM drives <settings/floppycdrom:|cdrom| CD-ROM drives>` and :doc:`removable storage drives <removable>` to be attached as a single mass storage device. Shortcuts to the storage device pages are provided.
