Disk images
===========

86Box supports a large variety of disk image formats for the emulated storage drives.

.. raw:: html

  <style>
    /* There's no getting around Sphinx automatically sizing columns without some CSS.
       It's that kind of recurring issue a lot of people had but nobody ever addressed. */
    table.docutils:has(colgroup) > tbody > tr > td:not(:last-child),
    table.docutils:not(:has(colgroup)) > tbody > tr > td {
      white-space: nowrap;
    }
    table.docutils:has(colgroup) > tbody > tr > td:last-child {
      min-width: 300px;
    }
  </style>

Hard disk images
----------------

Supported formats:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Format
    - File extension
    - Notes

  * - Raw image
    - Many
    - Extensions include: .hdd .ima .img

  * - Japanese FDI
    - .hdi
    -

  * - :doc:`../dev/formats/hdx`
    - .hdx
    -

  * - Virtual Hard Disk
    - .vhd
    - Fixed, Dynamic and Differencing VHDs are supported through the `MiniVHD <https://github.com/shermp/MiniVHD>`_ library.

Hard disk size limits
^^^^^^^^^^^^^^^^^^^^^

There are limits to how big of a hard disk an emulated machine can accept. Such limits will vary depending on the machine's BIOS. The table below lists all important limits applicable to the IDE bus:

.. list-table::
  :header-rows: 1

  * - Limit
    - Disk size
    - Cylinders
    - Heads
    - Sectors

  * - 20-bit CHS
    - 504 MB
    - 1024
    - 16
    - 63

  * - 12-bit cylinder
    - 2015 MB
    - 4095
    - 16
    - 63

  * - ECHS translation
    - 4032 MB
    - 1024
    - 128
    - 63

  * - Revised ECHS
    - 7560 MB
    - 1024
    - 240
    - 63

  * - LBA translation
    - 8064 MB
    - 1024
    - 256
    - 63

  * - 16-bit cylinder
    - 32255 MB
    - 65535
    - 16
    - 63

  * - 28-bit LBA
    - 131071 MB
    - 65536
    - 16
    - 256

Disk overlay software such as the :ref:`Vision Systems LBA Enhancer <settings/peripherals:|isa_rom| ISA ROM Cards>` or *Ontrack Disk Manager* can work around BIOS limits and allow booting of larger IDE hard drives, with the same caveats as using such software on a real machine. The maximum supported disk image size for IDE or SCSI is 131071 MB.

Floppy disk images
------------------

Supported formats:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Format
    - File extension
    - Notes

  * - Raw image
    - Many
    - Extensions include: .bin .dsk .flp .hdm .ima .img .vfd .xdf

  * - :doc:`../dev/formats/86f`
    - .86f
    - Once loaded, any image can be converted to 86F through the :ref:`status bar <usage/statusbar:|floppy_35| |floppy_525| Floppy drives>` or :ref:`Media menu <usage/menubar:Media>`.

  * - CopyQM
    - .cq / .cqm
    -

  * - DiskDupe
    - .ddi
    -

  * - EZ-DisKlone plus
    - .fdf
    -

  * - Formatted Disk Image
    - .fdi
    - Read only.

  * - HxC MFM
    - .mfm
    - Read only.

  * - ImageDisk
    - .imd
    -

  * - Japanese FDI
    - .fdi
    -

  * - PCjs JSON
    - .json
    - Read only. v2 format only, as the previous v1 is no longer in circulation.

  * - Teledisk
    - .td0
    - Read only.

Floppy disk detection
^^^^^^^^^^^^^^^^^^^^^

86Box determines the physical media format (sides, tracks per side, sectors per track, bytes per sector) of a floppy disk image through the following methods:

1. Image file header data - not applicable for **Raw** and **DiskDupe** formats;
2. `DOS BIOS Parameter Block <https://en.wikipedia.org/wiki/BIOS_parameter_block>`_ data within the image;
3. If all else fails, a guess is made based on the image file's size.

The BIOS Parameter Block detection method may behave incorrectly with non-DOS floppy disks. Installation floppies for UNIX and Linux are common examples of non-DOS disks. Disabling :ref:`Check BPB <settings/floppycdrom:|floppy_tab| Floppy drives>` is strongly recommended when accessing these, as an inaccurate BPB detection may result in read errors, data corruption and other issues.

.. note:: When using a **Raw** image of a non-DOS floppy with Check BPB disabled, make sure the image file is not truncated (smaller than its media size), otherwise incorrect behavior may still occur.

MO / removable disk images
--------------------------

Supported formats:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Format
    - File extension
    - Notes

  * - Raw image
    - Many
    - Extensions include: .ima .img

  * - Japanese FDI
    - .mdi / .zdi
    -

CD-ROM / DVD-ROM optical disc images
------------------------------------

Supported formats:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Format
    - File extension
    - Notes

  * - ISO
    - .iso
    - Represents only a single data track, no audio tracks supported.

  * - Cue sheet
    - .cue + .bin
      
      (+ optional audio)
    - 

  * - TOC
    - .toc + .bin
      
      (+ optional audio)
    - 

  * - Alcohol 120%
    - .mds + .mdf
    - Support for Daemon Tools MDS v2 images will not be available on Windows hosts if the included ``mdsx.dll`` file is missing from the 86Box directory.

  * - Daemon Tools
    - .mdx
    - Support will not be available on Windows hosts if the included ``mdsx.dll`` file is missing from the 86Box directory.

  * - Nero
    - .nrg
    - 

  * - CloneCD
    - .ccd + .img + .sub
    - 

  * - BlindWrite
    - .b5t / .b6t
    - Only BlindWrite 5 and 6 formats are supported.

  * - `CHD <https://docs.mamedev.org/tools/chdman.html>`_
    - .chd
    - The :ref:`usage/preferences:Precache CHD files into memory` option preloads uncompressed image contents into RAM for improved performance.

  * - `AaruFormat <https://aaru.app/>`_
    - .aaruf / .aif / .aaruformat
    - Support will not be available on Windows hosts if the included ``libaaruformat.dll`` file is missing from the 86Box directory.

CD audio
^^^^^^^^

Compact Disc Digital Audio (CDDA) playback through the emulated CD-ROM drives is supported with most image formats, with the notable exception of ISO file images. Audio output is enabled on the first CD-ROM drive and muted on subsequent drives by default; individual drives can be muted or unmuted through the :ref:`status bar <usage/statusbar:|cdrom| |dvdrom| CD-ROM drives>` or :ref:`Media menu <usage/menubar:Media>`.

For **Cue sheet** and **TOC** images, audio tracks in raw (.bin), encapsulated (.wav) and compressed (.mp3 .ogg .flac) formats are supported.

Multiple session support
^^^^^^^^^^^^^^^^^^^^^^^^

CDs containing multiple sessions (sometimes branded "Enhanced CD") is supported on the **Cue sheet**, **Alcohol 120%**, **Daemon Tools**, **Nero** and **AaruFormat** image types. Other image types do not support representing multiple sessions.

For **Cue sheet** images, multiple sessions are implemented through the unofficial ``REM SESSION XX`` extension, not supported by the original CDRWIN software nor many other Cue-supporting applications.

.. container:: toggle

    .. container:: toggle-header

        Example of a multi-session Cue sheet

    .. code-block:: none

        FILE "data.bin" BINARY
        REM SESSION 01
          TRACK 01 AUDIO
            INDEX 01 00:00:00
        REM SESSION 02
          TRACK 02 MODE2/2352
            INDEX 01 05:00:00

CHD support
^^^^^^^^^^^

CHD files are most often seen in software sets intended for the `MAME <https://www.mamedev.org/>`_ emulator, but other sources exist, including self-made images created with the ``chdman`` utility.  86Box only supports CHDs that represent CD and DVD media, other CHD types (such as hard disk and LaserDisc) are not supported.

Cassette tape images
--------------------

Supported formats:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Format
    - File extension
    - Notes

  * - Raw PCM audio
    - Many
    - Extensions include: .pcm .raw

      Audio format must be unsigned 8-bit mono.

  * - PCE cassette
    - .cas
    -

  * - Wave audio
    - .wav
    - Audio format must be unsigned 8-bit mono.

PCjr cartridge images
---------------------

Supported formats:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Format
    - File extension
    - Notes

  * - Raw image
    - Many
    - Extensions include: .a .b .bin

  * - JRipCart
    - .jrc
    -

Creating and using disk images
------------------------------

Disk images are a convenient way to transfer files in and out of emulated machines, without the complexity of setting up networking. There are many different command line and GUI tools available for manipulating disk images on each host operating system.

.. warning:: Before editing or mounting any disk images, make sure they are **not in use** by any emulated machine that is currently running.

Editing and mounting on Windows
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

**WinImage** or **PowerISO** can be used to create and manipulate disk images on Windows.

VHD images can be natively mounted by double-clicking them on File Explorer, or through the **Disk Management** tool (``diskmgmt.msc``): select *Action* > *Attach VHD* to mount an image. Eject the drive through File Explorer to unmount. The ``diskpart`` `command line utility <https://docs.microsoft.com/en-us/windows-server/administration/windows-commands/diskpart>`_ also provides VHD mounting/unmounting functionality.

Mounting on macOS
^^^^^^^^^^^^^^^^^

macOS can natively mount raw hard disk and floppy images formatted as **FAT** and its variants. Open the image in Finder to mount it, and eject the disk to unmount.

Editing on Linux and macOS
^^^^^^^^^^^^^^^^^^^^^^^^^^

The `mtools <https://www.gnu.org/software/mtools/>`_ suite is "a collection of utilities to access MS-DOS disks from GNU and Unix without mounting them". It can be used to create floppy disk images and directly copy files to them. The ``mtools`` package is available on many Linux distributions, as well as macOS Homebrew.

Creating floppy images
**********************

The following command will create a 1.44M (1440 KB, double-sided, 18 sectors per track, 80 cylinders) floppy image named ``floppy.img`` with a label of ``LABEL``:

.. code-block::

  mformat -f 1440 -v LABEL -C -i floppy.img ::

The ``-f`` option specifies the format of the floppy being created. The command can be adjusted for format, label, and image name as needed. Refer to the `mtools documentation <https://www.gnu.org/software/mtools/manual/mtools.html#mformat>`_ for a full list of supported formats.

Copying files to floppy images
******************************

The following command will copy ``file1`` and ``file2`` to the floppy image ``floppy.img``:

.. code-block::

  mcopy -i floppy.img file1 file2 ::

Wildcards are also supported with ``mcopy``.

.. note:: The ``::`` is required to let ``mtools`` know there are no more files to copy or arguments to process.

Mounting on Linux
*****************

Linux can natively mount raw disk images (floppy or hard disk) of most types (``FAT`` and ``NTFS`` included).  The easiest path is to use `losetup <https://manpages.debian.org/bookworm/mount/losetup.8.en.html>`_ so that partitions can be properly recognized.  Floppies are not normally partitioned, and you can use `mount <https://manpages.debian.org/bookworm/mount/mount.8.en.html>`_ directly.

All following commands must be run as root:

.. code-block:: sh

   losetup -fP /path/to/86box/hdd
   losetup                         # to verify which loopback device was set up.
                                   # Assuming /dev/loop0 was selected:
   mount /dev/loop0p1 /mnt         # Mount the first partition at /mnt

Disk images should at least be unmounted before running 86Box again, and preferably detached too:

.. code-block::

   umount /mnt
   losetup -d /dev/loop0

Partitionless media can be mounted directly:

.. code-block::

   mount /path/to/86box/fdd /mnt

VHD images may be mounted via `qemu-nbd <https://manpages.debian.org/bookworm/qemu-utils/qemu-nbd.8.en.html>`_:

.. code-block::

   modprobe nbd max_part=16
   qemu-nbd -f vpc -c /dev/nbd0 /path/to/86box/hdd
   mount /dev/nbd0p1 /mnt
     # After doing some work...
   umount /mnt
   qemu-nbd -d /dev/nbd0
