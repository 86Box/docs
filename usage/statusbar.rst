Status bar
==========

The status bar located at the bottom of the 86Box window provides icons related to devices attached to the emulated machine. Move your mouse cursor over an icon to see what device it represents. **Most icons can be clicked on** to access options related to their respective devices, which are listed below, and image files can be dropped on the icons for removable media devices such as floppy and CD-ROM drives.

Additionally, green or red indicator lights will appear on the lower corners of an icon when its device is in use, denoting reads and writes respectively, unless :ref:`Update status bar icons <usage/menubar:Tools>` is disabled. Some devices also provide an additional indicator on the lower left corner.

|cassette| Cassette deck
------------------------

A cassette tape icon will appear if :ref:`IBM cassette emulation <settings/storage:Cassette>` is enabled. An indicator will appear on the lower left corner of the icon while the cassette is played or recorded.

* **New image:** create a new cassette tape image file.
* **Existing image:** insert a :ref:`cassette tape image file <hardware/diskimages:Cassette tape images>` into the deck. Dragging and dropping an image file on the icon will also load it.
* **Existing image (Write-protected):** insert a cassette tape image file into the deck as a read-only tape.
* A history of the last few images that were loaded into the deck. Click on an entry to load it back.
* **Record:** start recording data to the cassette tape. Not available if the tape is read-only.
* **Play:** start playing the cassette tape.
* **Rewind to the beginning:** rewind the cassette tape to its beginning.
* **Fast forward to the end:** fast forward the cassette tape to its end.
* **Eject:** remove the currently-inserted cassette tape from the deck.

|cartridge| PCjr cartridges
---------------------------

Two cartridge icons will appear if the **IBM PCjr** is being emulated. Each icon corresponds to a cartridge slot on the PCjr's front panel.

* **Image:** insert a :ref:`cartridge image file <hardware/diskimages:PCjr cartridge images>` into this slot. Inserting a cartridge will reset the PCjr. Dragging and dropping an image file on the icon will also load it.
* A history of the last few images that were loaded into this slot. Click on an entry to load it back.
* **Eject:** remove the currently-inserted cartridge from this slot.

|floppy_35| |floppy_525| Floppy drives
--------------------------------------

A 3.5" or 5.25" floppy icon will appear for each configured :ref:`floppy drive <settings/floppycdrom:|floppy_tab| Floppy drives>`.

* **New image:** create a new disk image file. Opens the *New Image* window, which lets you select the image size and where to save the file.
* **Existing image:** insert a :ref:`disk image file <hardware/diskimages:Floppy disk images>` into this drive. Dragging and dropping an image file on the icon will also load it.
* **Existing image (Write-protected):** insert a disk image file into this drive as a read-only disk.
* **Mount folder:** insert a temporary disk with the contents of a host folder into this drive. See :ref:`hardware/diskimages:Mounting folders and archives` for more information.
* A history of the last few images that were loaded into this drive. Click on an entry to load it back.
* **Use host floppy drive:** attach a host floppy drive to this emulated drive. Only available on Linux and macOS hosts.
* **Export to 86F:** convert the currently-inserted disk image file to 86Box's :doc:`../dev/formats/86f` surface image format. You will be asked where to save the converted file.
* **Next disk** / **Previous disk:** switch between the images of a :ref:`multiple disk set <hardware/diskimages:Multiple disk sets>`.
* **Eject:** remove the currently-inserted disk from this drive, or detach a host drive.

|cdrom| |dvdrom| CD-ROM drives
------------------------------

An optical disc icon will appear for each configured :ref:`CD-ROM drive <settings/floppycdrom:|cdrom| CD-ROM drives>`. The icon indicates the drive's capabilities: |cdrom_small| CD-ROM, |cdr_small| CD-R, |cdrw_small| CD-RW, |pd_small| PD, |dvdrom_small| DVD-ROM, |dvdram_small| DVD-RAM, |hd_dvdrom_small| HD DVD-ROM or |bdrom_small| Blu-ray. An indicator will appear on the lower left corner of the icon while :ref:`hardware/diskimages:CD audio` is played or paused.

* **Mute:** mute any CD audio played through this drive's analog output. CD audio is unmuted by default on the first configured CD-ROM drive.
* **New CD-R / CD-RW / DVD-RAM / PD cartridge image:** insert a new blank disc or cartridge into this drive. You will be asked where to save the image file. Only the media types which can be written by the drive are available. See :ref:`hardware/diskimages:Recordable and rewritable media` for more information.
* **Image:** insert a :ref:`disc image file <hardware/diskimages:CD-ROM / DVD-ROM optical disc images>` into this drive. Dragging and dropping an image file on the icon will also load it.
* **Mount folder:** insert a virtual disc with the contents of a host folder into this drive. Dragging and dropping a folder on the icon will also load it. See :ref:`hardware/diskimages:Folders as optical discs` for more information.

  * The default option creates a disc with standard ISO 9660 file names, along with long file names for Windows (Joliet) and UNIX-like (Rock Ridge) operating systems.
  * **High Sierra** creates a disc in the format which preceded ISO 9660, for early operating systems and CD-ROM drivers.
  * **UDF only** creates a disc in the format commonly used by DVDs. Requires an operating system with UDF support, such as Windows 98 and newer.

* A history of the last few images, folders or host drives that were loaded into this drive. Click on an entry to load it back.
* A list of host CD-ROM or DVD-ROM drives available for passthrough. Click on an entry to attach it to the emulated drive.
* **Next disc** / **Previous disc:** switch between the images of a :ref:`multiple disk set <hardware/diskimages:Multiple disk sets>`.
* **Eject:** remove any disc inserted into this drive, or detach a host drive.

|rdisk| |zip| |jaz| |syquest| |mo| |tape| |md| Removable disk, MO, tape and MD DATA drives
------------------------------------------------------------------------------------------

A removable disk, ZIP, Jaz, SyQuest, MO, tape or MD DATA icon will appear for each configured :doc:`additional removable storage drive <../settings/removable>`.

* **New image:** create a new disk image file. Opens the *New Image* window, which lets you select the image size and where to save the file.
* **Existing image:** insert a :ref:`disk image file <hardware/diskimages:MO / removable disk images>` into this drive. Dragging and dropping an image file on the icon will also load it.
* **Existing image (Write-protected):** insert a disk image file into this drive as a read-only disk.
* **Mount folder:** insert a temporary disk with the contents of a host folder into this drive. Not available on tape and MD DATA drives. See :ref:`hardware/diskimages:Mounting folders and archives` for more information.
* A history of the last few images that were loaded into this drive. Click on an entry to load it back.
* **Eject:** remove the currently-inserted disk from this drive.

|hard_disk| Hard disks
----------------------

A hard disk icon will appear for each configured :doc:`hard disk bus <../settings/hdd>`. For example, if you have both IDE and SCSI hard disks configured, two hard disk icons will appear: one representing all IDE disks, and another one representing all SCSI disks. No options are available.

|network| Network
-----------------

A network icon will appear for each configured :doc:`network card <../settings/network>`.

* **Connected:** connect this card to its network. Network cards with link state detection support will report a disconnected cable if this option is unchecked.

A separate icon will appear for each network card inserted into a :ref:`PC Card socket <usage/statusbar:|pcmcia| PC Cards>`.

|usb_port| USB ports
--------------------

A USB icon will appear if the emulated machine has any working USB ports, either on-board or through a :ref:`USB controller card <settings/ports:|ports| USB>`. Its indicator lights can be disabled separately through the :ref:`Show USB activity <usage/menubar:Tools>` option.

Clicking the icon displays a list of USB ports and any devices connected to them. USB devices can be plugged and unplugged at any time, as long as the emulated operating system supports it. The following options are available on **empty ports** and ports with a USB flash drive:

* **New USB flash drive:** create a new image file and plug it in as a USB flash drive. Opens a window which lets you select the drive's size and format (blank, FAT16 or FAT32), and where to save the file.
* **Existing image:** plug a raw disk image file in as a USB flash drive.
* **Existing image (Write-protected):** plug a raw disk image file in as a read-only USB flash drive.
* **Mount folder:** plug in a temporary USB flash drive with the contents of a host folder. See :ref:`hardware/diskimages:Mounting folders and archives` for more information.
* **Plug in [device name]:** plug another USB device configured on the emulated machine into this port, unplugging it from its current port if required.
* A history of the last few images that were used as USB flash drives. Click on an entry to plug it back in.
* **Unplug:** unplug the USB flash drive from this port.

Ports with **any other device** provide options to **Unplug** the device or **Move** it to a different port. Unplugged devices can be plugged back in through any empty port, or through the device's own entry on the :ref:`Media menu <usage/menubar:Media>`.

|pcmcia| PC Cards
-----------------

A PC Card icon will appear if a :ref:`PC Card controller <settings/peripherals:|pcmcia| PCMCIA>` is enabled. Clicking the icon displays the controller's two sockets, with the following options available for each socket:

* **Empty:** remove the currently-inserted card from this socket.
* A list of network and SCSI cards. Click on an entry to insert it into this socket.
* **CompactFlash:** insert a CompactFlash card from an image file. A **New CompactFlash card** can be created with the same options as a new :ref:`USB flash drive <usage/statusbar:|usb_port| USB ports>`.

.. note:: PC Cards can be inserted and removed at any time, but card and socket services must be running on the emulated operating system for cards to be detected.

|sound| Sound
-------------

This icon is always present, providing options to control all audio produced by the emulated machine's PC speaker, :doc:`sound cards <../settings/sound>` and other sound hardware.

* **Mute:** mute all audio. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`M` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to mute or unmute audio.
* **Sound gain:** open the sound mixer, which allows for adjusting the loudness of all audio through the *Master* slider, as well as each individual sound source on the emulated machine, such as the PC speaker, sound cards, CD audio and MIDI. All sliders range from -18 dB to +18 dB. Press *Cancel* to discard any changes.
* **MIDI output device:** switch to a different :ref:`MIDI output device <settings/sound:MIDI Out Device>`.
* **Send MIDI command:** send a *GM System On*, *GS Reset*, *XG System On*, *MT-32 Reset* or *All notes off* command to the MIDI output device, or restart the device. This is useful for silencing notes which are stuck, or for resetting the device after an application changes its settings.
* **Show MIDI LCD:** display the LCD screen of an emulated Roland MT-32, CM-32L or Sound Canvas synthesizer on a separate window. Right-click the window for additional options.

.. note:: Sound options do not apply to MIDI music sent to a software synthesizer through the :ref:`System MIDI <settings/sound:MIDI Out Device>` device, as these synthesizers are external to 86Box.

|recompiler| |interpreter| Dynamic recompiler
---------------------------------------------

A dynamic recompiler / interpreter icon will appear if the :ref:`dynamic recompiler <settings/machine:Dynamic Recompiler>` is enabled, displaying whether or not the recompiler is currently enabled.

* **Force interpretation / Allow recompilation:** temporarily disable the recompiler. Uncheck this option to reenable it. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`I` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to control this option.

Board LEDs
----------

General purpose indicator lights present on some machines are displayed as separate icons. The **Technologic Systems TS-3100**, **TS-3200** and **TS-3400** have one such light, which can be controlled by software. No options are available.

Additional information area
---------------------------

This area, located to the right of the icons described above, contains additional information which may be provided by components such as the :ref:`settings/peripherals:ISABugger` and :ref:`settings/peripherals:POST card`.

MT-32 display
^^^^^^^^^^^^^

Any text messages sent to the LCD screen of an :ref:`emulated Roland MT-32/CM-32L synthesizer <settings/sound:MIDI Out Device>` are displayed here.

ISABugger
^^^^^^^^^

The ISABugger's hexadecimal displays and LED banks are displayed here. See :doc:`../hardware/isabugger` for more information.

POST card
^^^^^^^^^

The leftmost hexadecimal value is the most recent POST code reported, while the rightmost value is the second most recent code, like on a real dual-display POST card. A value of ``--`` indicates that no POST code has been reported yet.

.. note:: The additional information area can only be used by one component at a time. The MT-32 display has the highest priority, followed by both the ISABugger and POST card with the same priority (taking over whenever they're written to).

Refresh rate indicator
----------------------

The emulated monitor's current refresh rate, as defined by the :doc:`display hardware <../settings/display>`. *No signal* is displayed if the video card is not producing an image.

A *Monitor in sleep mode* message is displayed if the emulated monitor has been put into DPMS sleep mode by the operating system. Pressing a key or moving the mouse is often enough to wake the monitor up.

|num_lock_off| |caps_lock_off| |scroll_lock_off| Keyboard indicators
--------------------------------------------------------------------

Indicator lights for |num_lock_off_small| Num Lock, |caps_lock_off_small| Caps Lock and |scroll_lock_off_small| Scroll Lock on the emulated keyboard are displayed on the right side of the status bar.

A |kana_lock_off_small| Kana Lock indicator is also displayed when emulating a :ref:`Japanese AX keyboard <settings/input:Keyboard>` or an NEC PC-98 machine.
