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

  * - SL9821
    - .slh
    -

  * - T98 / T98-Next
    - .thd / .nhd
    -

  * - Virtual98
    - .hdd
    -

  * - :doc:`../dev/formats/hdx`
    - .hdx
    -

  * - Virtual Hard Disk
    - .vhd
    - Fixed, Dynamic and Differencing VHDs are supported through the `MiniVHD <https://github.com/shermp/MiniVHD>`_ library.

  * - QEMU Copy-On-Write v2
    - .qcow2 / .qcow
    - See :ref:`hardware/diskimages:QCOW2 support` for more information.

QCOW2 support
^^^^^^^^^^^^^

86Box can create and use QCOW2 images, which are compatible with `QEMU <https://www.qemu.org>`_ and other virtualizers. These images only take up disk space as data is written to them, like dynamic VHDs.

* **Differencing** images store all changes made to a parent image, which can be in QCOW2, VHD or raw format. If the parent image has been moved, 86Box will offer to locate it when adding the differencing image to a machine.
* Encrypted images and those using version 1 of the format are not supported. Use the ``qemu-img convert`` command to convert these to a compatible image.
* Creating snapshots, compacting images and merging differencing images are not supported by 86Box. Use the ``qemu-img`` command for these operations while the image is not in use by a running machine.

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

Disk overlay software such as the :ref:`LBA Enhancers <settings/peripherals:|isa_rom| ISA ROM Cards>` or *Ontrack Disk Manager* can work around BIOS limits and allow booting of larger IDE hard drives, with the same caveats as using such software on a real machine. The maximum supported disk image size for IDE or SCSI is 131071 MB.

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
    - Extensions include: .bin .dsk .flp .hdm .ima .img .vfd .xdf .144 .720

  * - :doc:`../dev/formats/86f`
    - .86f
    - Once loaded, any image can be converted to 86F through the :ref:`status bar <usage/statusbar:|floppy_35| |floppy_525| Floppy drives>` or :ref:`Media menu <usage/menubar:Media>`.

  * - CopyQM
    - .cq / .cqm
    -

  * - D88
    - .d88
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

  * - KryoFlux stream
    - .raw
    - Read only. Selecting any track file loads the entire set.

  * - PCE Flux Image
    - .pfi
    - Read only.

  * - PCE Raw Image
    - .pri
    -

  * - PCE Sector Image
    - .psi
    -

  * - PCjs JSON
    - .json
    - Read only. v2 format only, as the previous v1 is no longer in circulation.

  * - SuperCard Pro
    - .scp
    - Read only.

  * - T98-Next
    - .nfd
    -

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
    - .mdi / .sdi / .zdi
    -

MD DATA images
--------------

MD DATA discs are raw images with the .img file extension. The disc's table of contents is stored in a separate file with the same name followed by ``.utoc.bin``, so make sure to keep both files together when moving an image.

Tape images
-----------

Tapes are stored in images with the .tap file extension.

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

Host folders and archives can also be mounted as discs. See :ref:`hardware/diskimages:Mounting folders and archives` for more information.

Recordable and rewritable media
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Some of the emulated :ref:`optical drives <settings/floppycdrom:|cdrom| CD-ROM drives>` can write to media. Blank media can be created through the :ref:`status bar <usage/statusbar:|cdrom| |dvdrom| CD-ROM drives>` or :ref:`Media menu <usage/menubar:Media>`:

.. list-table::
  :header-rows: 1
  :widths: 190 140 549

  * - Media type
    - File extension
    - Notes

  * - CD-R / CD-RW
    - .aaruf
    - The drive must be empty when creating a new disc. The image file is updated once the burning software closes a session.

  * - DVD-RAM
    - .dvdram / .iso / .qcow2 / .vhd
    - 4.7 GB capacity. Images in .vhd (dynamic) and .qcow2 formats only take up disk space as data is written to them.

      An .iso image is only writable if it is blank, or was formatted with the UDF file system alone.

  * - PD cartridge
    - .pd / .pdi / .img
    - 650 MB capacity. PD drives can also read regular CD-ROM images.

DVD-RAM discs and PD cartridges work the same way as removable media disks: they must be formatted by the emulated operating system before use, and files can be written to them at any time without burning software.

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

Mounting folders and archives
-----------------------------

A folder on the host system can be mounted as a disc or disk on most removable media drives, as a quick way to transfer files to the emulated machine without creating a disk image. Use the *Mount folder* option for the respective drive on the :doc:`status bar <../usage/statusbar>` or :ref:`Media menu <usage/menubar:Media>` to mount a folder. **Archives** such as .zip, .7z, .rar and .tar.gz files are also supported, and can be selected as if they were image files.

* On CD-ROM and other optical drives, the folder is presented as a read-only disc. See :ref:`hardware/diskimages:Folders as optical discs` for more information.
* On floppy, removable disk and MO drives, as well as USB flash drives, the folder is copied to a **temporary** FAT-formatted disk when it is mounted. The emulated machine can write to this disk, but **any changes are lost** when the disk is ejected, and are never written back to the folder or archive. See :ref:`hardware/diskimages:Folders as FAT disks` for more information.

.. note:: Do not change the contents of a folder on the host while it is mounted. Mount the folder again after making any changes, so that the emulated machine can see them.

Folders as optical discs
^^^^^^^^^^^^^^^^^^^^^^^^

The disc's file system depends on the option used to mount the folder:

.. flat-table::
  :header-rows: 1
  :widths: 210 110 559

  * - Option
    - File system
    - File names

  * - :rspan:`2` Mount folder
    - ISO 9660
    - Converted to uppercase 8.3 format, for DOS and other operating systems without long file name support.

  * - Joliet
    - Up to 110 characters, for Windows 95 and newer.

  * - Rock Ridge
    - Same as the host, for Linux and other UNIX-like operating systems. Very long names (over 160 bytes) may be shortened.

  * - Mount folder (High Sierra)
    - High Sierra
    - Converted to uppercase 8.3 format.

  * - Mount folder (UDF only)
    - UDF 1.02
    - Up to 254 characters, or 127 if the name has any characters outside of the Western European (Latin-1) set.

ISO 9660, Joliet and Rock Ridge are all present on the same disc, and the emulated operating system will use the best one it supports. The disc's volume label is based on the folder's name.

File names are changed where required by each file system:

* Characters which are not allowed are replaced with underscores. 8.3 names only support letters, numbers and some symbols; any accented, Japanese or other special characters are also replaced.
* Names which are too long are shortened, keeping the file extension where possible.
* Names which would be repeated within the same folder are numbered, such as ``LONGNA~1.TXT`` for 8.3 or ``name (2).txt`` for Joliet.

The following limitations apply:

* Files are limited to **4 GB** each, except on UDF. Larger files are cut off at that size.
* The disc must fit within the largest media type supported by the drive, unless :ref:`Unlimited capacity <settings/floppycdrom:|cdrom| CD-ROM drives>` is enabled on the drive's settings.
* File data is read directly from the host folder as it is requested by the emulated machine. Files which cannot be accessed, or were deleted or reduced in size after mounting, result in **disc read errors**, while folders which cannot be accessed appear empty.
* Symbolic links are followed. Avoid mounting folders containing link loops.

Bootable discs
^^^^^^^^^^^^^^

A bootable disc can be created by adding a ``[BOOT]`` subfolder to the folder being mounted, containing a boot image with one of the following names:

.. list-table::
  :class: literal-table
  :header-rows: 1

  * - Boot type
    - File name

  * - No emulation
    - ``Boot-NoEmul.img``

  * - 1.2 MB floppy
    - ``Boot-1.2M.img``

  * - 1.44 MB floppy
    - ``Boot-1.44M.img``

  * - 2.88 MB floppy
    - ``Boot-2.88M.img``

  * - Hard disk
    - ``Boot-HardDisk.img``

This is the same structure created by `7-Zip <https://www.7-zip.org>`_ when extracting a bootable ISO image, allowing the contents of a disc to be extracted, modified and mounted while keeping it bootable.

* The boot image is **hidden** from the disc's file system, along with the ``[BOOT]`` folder itself if it contains no other files.
* Only one boot image should be present. If 7-Zip extracts multiple images, with a number at the start of their names, rename the desired one to match the table above.
* Boot images in *No emulation* mode are loaded to memory in their entirety, and should only contain a boot loader.
* Windows 2000, XP and Server 2003 installation discs are automatically detected, and have their file names adjusted for compatibility with their boot loader.
* Some boot loaders, such as ISOLINUX, depend on information about their location on the original disc, and may not work.

.. note:: Bootable discs are not supported by the *High Sierra* and *UDF only* options.

Folders as FAT disks
^^^^^^^^^^^^^^^^^^^^

The type of disk is automatically selected according to the drive:

* **Floppy drives** always use a disk of the drive's highest standard capacity, such as 1.44 MB on a 3.5" 1.44M drive.
* **Removable disk and MO drives** use the drive's default media type, or the smallest other type which can hold all files if they don't fit.
* **USB flash drives** have a capacity of 256 MB, or as much as required to hold all files, up to 32 GB.

If the contents don't fit in the largest disk available, as many files as possible are copied, and a warning is displayed. The file system is FAT12 below 16 MB, FAT16 up to 2 GB or FAT32 above that; make sure FAT32 is supported by the emulated operating system before mounting a large folder.

* Both long file names and 8.3 names are provided. Accented and other special characters are kept in 8.3 names if they exist in the host's DOS code page (Windows hosts) or code page 437 (other hosts). The Shift-JIS code page is used instead if 86Box is set to Japanese or if a Japanese machine is being emulated.
* Files larger than **4 GB**, symbolic links and files which cannot be accessed are left out.
* On FAT12 and FAT16, the number of files and folders at the top level is limited to 512, or less on floppy disks. Long file names count as multiple files. Move files to a subfolder to work around this limitation.
* The disk is not bootable.
* Changes made to the disk by the emulated machine may also be lost when the machine is hard reset.

Archives
^^^^^^^^

Files within an archive are presented as if they had been extracted to a folder, with the same rules as above. Discs always use the default ISO 9660, Joliet and Rock Ridge option.

* Encrypted files and symbolic links are left out. Damaged files may be left out or incomplete.
* Files larger than **4 GB** are cut off at that size on discs, or left out on FAT disks.
* Mounting a large archive may take some time and temporary disk space, as its contents have to be extracted first.

Multiple disk sets
------------------

The **Next disc / disk** and **Previous disc / disk** options for floppy and optical drives on the :doc:`status bar <../usage/statusbar>` or :ref:`Media menu <usage/menubar:Media>` switch between the images of a multiple disk set, without having to select each file:

* Image files in the same folder are considered part of a set if their names only differ by a number, such as ``Disk 1.img`` and ``Disk 2.img``.
* **M3U playlists** can be used for image files with other naming schemes. A playlist is a plain text file containing the name of or path to one image file per line. Selecting a playlist as an image file loads the first image on it.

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
