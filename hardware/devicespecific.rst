Device-specific notes
======================

This |page| contains important notes related to various devices emulated by 86Box.

----

|display| Display
-----------------

.. rubric:: Conexant Fusion 878A

* Certain AVerTV releases made for the AVermedia AVerTV GO will not output any video properly on processors without MMX, and certain other releases may instead crash on emulated processors with MMX due to a bug in the application itself if video enhancement effects are enabled.

* The FM radio program as bundled with certain PCTV Studio releases will time out autoscanning for FM stations if the first one is configured to be present in the 95.0 MHz (or later) frequencies.

.. rubric:: ATI Mach64GX

* After creating an emulated machine or :ref:`wiping NVRAM <usage/manager:Machine list>`, the card must be configured using the ``INSTALL.EXE`` DOS utility included with Windows driver packages, otherwise the drivers for many operating systems will exhibit issues.

.. rubric:: Cirrus Logic GD5420

* The driver included with Windows NT 3.1 does not properly support the extra video modes that are unlocked when the card is configured with 1 MB of video memory.

.. rubric:: Rage XL

* Certain drivers made for Windows 98/ME require both an ACPI machine and the OS itself to use the ACPI drivers. Without ACPI enabled in the OS, these drivers will either exhibit serious issues or crash the OS during certain operations, such as corruption when fullscreening MS-DOS Prompt windows, shutting down/rebooting Windows when it displays the shutting down screens, system or application crashes when playing back DVD videos, etc. Ensure ACPI is enabled in Windows itself before installing those.

.. rubric:: Weitek Power 9100

* DSystems Papilio UltraCAD Windows 9x drivers made for the DSystems Papilio UltraCAD cards cannot work properly on Windows 98 or later OSes due to a bug in the driver itself causing missing/broken elements in the window graphics or even corrupted graphics being drawn in rare cases. Use other drivers if possible.

|sound| Sound
-------------

.. rubric:: HP Multimedia Pro 16V-A

* Early BIOS implementations of ISA Plug and Play, such as that in the **ASUS PVI-486SP3**, may fail to boot with this card due to its dummy PnP device for the disabled IDE controller.

|network| Network
-----------------

.. rubric:: Xircom Pocket Ethernet II

* The Windows NT 3.1 driver is not installable due to a broken ``OEMSETUP.INF`` file. Replace ``\NT\TAGFILE = xcspe2`` with ``TAGFILE = \NT\xcspe2`` in that file to fix it.

.. rubric:: Xircom Pocket Ethernet III

* The driver included with Windows 98 may fail to load with an error message due to a parallel port detection bug. Fix it by selecting an I/O address instead of a port name: on the *Network* control panel, select the *Xircom Pocket Ethernet III*, click *Properties*, go to the *Advanced* tab and change *LPT Port or I/O Address* to ``378`` for LPT1, ``278`` for LPT2 or ``3BC`` for LPT3.

|ports| Ports
-------------

.. rubric:: VIA VT83C572 PCI to USB Controller

* This early USB 1.1 controller is not supported by Windows 2000 (and potentially other operating systems) due to bugs in the real hardware.
