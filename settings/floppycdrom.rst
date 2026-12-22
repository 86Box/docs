|floppy_and_cdrom_drives| Floppy & CD-ROM drives
================================================

The **Floppy & CD-ROM drives** page contains settings related to the emulated machine's base removable storage drives.

|floppy_tab| Floppy drives
--------------------------

Up to eight floppy disk drives can be attached to the emulated machine, although most machines have a single floppy controller which provides access to the first four drives, and not all machines provide BIOS support for more than two drives.

Use the *Add...* and *Remove* buttons to add drives to or remove drives from the list. Select a drive and press *Properties*, or double-click it, to change its settings:

* **Type:** floppy drive to emulate. Click |clear| to search for types by name. Some types have special properties and should only be used in very specific applications:

  * **5.25" 1.2M 300/360 RPM**, **3.5" 1.44M/1.25M 300/360 RPM** and **3.5" 2.88M 300/360 RPM**: "3-mode" drives, which are capable of reading 360K 5.25" or NEC PC-98 3.5" disks if the emulated machine's BIOS supports 3-mode operation.
  * The special **PS/2** and **PC-98** drive types have been removed, as the required inversion of the Density Select pin is now performed automatically on IBM PS/2 and NEC PC-98 machines. For PC-98 machines, select the **3.5" 1.44M/1.25M 300/360 RPM** type instead.

* **Turbo timings:** run the drive mechanism as fast as possible. This decreases access times and makes some incorrectly-dumped floppies readable, but may cause issues with some operating systems and applications.
* **Check BPB:** use the `DOS BIOS Parameter Block <https://en.wikipedia.org/wiki/BIOS_parameter_block>`_ when determining the physical media format for a floppy image on this drive. See :ref:`hardware/diskimages:Floppy disk detection` for more details.
* **Audio:** emulate the mechanical sounds of a real floppy drive. A list of drive models to choose from is provided; the *None* option disables these sounds.

.. note::
  * Disabling *Check BPB* may be required in order to access UNIX/Linux installation floppies or other non-DOS disks, as outlined on :ref:`hardware/diskimages:Floppy disk detection`.
  * The *Audio* option is only available if the :ref:`asset pack <usage/roms:Asset pack>` is installed.

Floppy disk images can be inserted and removed through the :ref:`status bar <usage/statusbar:|floppy_35| |floppy_525| Floppy drives>` or :ref:`Media menu <usage/menubar:Media>`.

|cdrom| CD-ROM drives
---------------------

CD-ROM and other optical disc drives can be attached to the emulated machine, limited only by the amount of channels available on its storage buses. Drives are grouped by the :doc:`storage controller <storage>` they're attached to; those listed under *No controller* are not accessible, as no controller is available for their storage bus.

Use the *Add...* and *Remove* buttons to add drives to or remove drives from the list. Select a drive and press *Properties*, or double-click it, to change its settings:

* **Bus:** storage bus to attach the drive to. :ref:`ATAPI (IDE) <settings/storage:Hard disk controllers>`, :ref:`SCSI <settings/storage:|scsi_controllers| SCSI controllers>`, LPT, :ref:`Hitachi, Mitsumi, Panasonic/MKE, Philips and Sony <settings/storage:CD-ROM controller>` interfaces are supported.
* **Channel**/**ID:** where to attach the drive on the selected storage bus. See :ref:`settings/hdd:Adding a new disk` for more information on IDE channels and SCSI IDs, and :ref:`settings/floppycdrom:Parallel port interfaces` for more information on the LPT bus.
* **CD**/**DVD**/**HD/BD speed:** maximum transfer speed for each of the drive's supported media types. Speeds can only be changed on the generic *86Box* drive models. *Turbo* makes the drive as fast as the storage bus allows.
* **Type:** optical drive model to identify as. A list of drive models (suitable for the selected bus) to choose from is provided; click |clear| to search for models by name or speed. The selected model determines which types of media can be used, as indicated by the drive's icon:

  * |cdrom_small| **CD-ROM**, |dvdrom_small| **DVD-ROM**, |hd_dvdrom_small| **HD DVD-ROM** and |bdrom_small| **Blu-ray** drives read the respective media.
  * |cdr_small| **CD-R** and |cdrw_small| **CD-RW** recorders can also burn blank discs.
  * |dvdram_small| **DVD-RAM** drives can also read and write DVD-RAM discs.
  * |pd_small| **PD** (Phase-change Dual) drives can also read and write 650 MB PD cartridges.
  * The generic :ref:`86B_ULTRA <settings/floppycdrom:Ultra drive>` model supports all media types except for PD cartridges.

  See :ref:`hardware/diskimages:Recordable and rewritable media` for more information on using writable media.
* **Unlimited capacity:** remove all disc capacity limits, allowing the drive to read discs or host folders larger than its supported media types.
* **Use EDC/ECC emulation:** enable checking of CD-ROM error correction data. Can be changed without a hard reset of the emulated machine.

.. note::
  * Some emulated machines have manufacturer restore discs locked to a specific drive model.
  * The **86Box 86B_CD 1.00** model emulates early versions of the ATAPI and SCSI standards as required by older drivers.
  * Disabling *Use EDC/ECC emulation* may be required for some copy-protected discs.
  * The **LPT** bus requires the specified parallel port to be :ref:`enabled <settings/ports:LPT1-4>` and not in use by a :ref:`PLIP network device <settings/network:Adapter>`, :doc:`hard disk <hdd>`, :ref:`removable disk drive <settings/removable:|mo| |rdisk_tab| |tape| |md| MO / Removable disk / Tape / MD DATA drives>` or :ref:`other parallel device <settings/ports:LPT1-4>`.

Disc images, host folders or host drives can be inserted and removed through the :ref:`status bar <usage/statusbar:|cdrom| |dvdrom| CD-ROM drives>` or :ref:`Media menu <usage/menubar:Media>`.

Ultra drive
^^^^^^^^^^^

The **86Box 86B_ULTRA 1.00** model supports nearly every type of optical media, for using different types of discs without having to change the drive model. It is available on the ATAPI, SCSI and LPT buses, and supports the following media:

.. list-table::
  :header-rows: 1

  * - Media type
    - Read
    - Write

  * - CD-ROM
    - ✔
    - ✖

  * - CD-R / CD-RW
    - ✔
    - ✔

  * - DVD-ROM
    - ✔
    - ✖

  * - DVD-RAM
    - ✔
    - ✔

  * - HD DVD-ROM
    - ✔
    - ✖

  * - Blu-ray (BD-ROM)
    - ✔
    - ✖

Read speeds can be adjusted separately for CD, DVD and HD DVD/Blu-ray media. This drive is identified by the |bdrom_small| Blu-ray icon.

.. note::
  * Most image formats do not specify whether a disc is an HD DVD or Blu-ray, in which case this drive identifies any image larger than 8.5 GB as a Blu-ray. Select the **86Box 86B_HDDVD 7.00** model instead if the emulated operating system or application must see an HD DVD. AaruFormat images and host drives are not affected, as they specify the disc type.
  * No real drive has this combination of features. Select a specific drive model if any software in the emulated machine has issues with this one.

Parallel port interfaces
^^^^^^^^^^^^^^^^^^^^^^^^

External drives connected to the parallel port contain an interface chip, which requires a specific driver on the emulated operating system. When attaching a hard disk, optical drive or ATAPI removable disk drive to the **LPT** bus, the *Channel* box determines both the parallel port and the interface to use. The following interfaces are available:

* **OnSpec 90c26**
* **Shuttle EPAT** (not available for optical drives)
* **Shuttle EPIA**
* **MicroSolutions BackPack**
* **Freecom Power**
* **Freecom IQ**

.. note:: **Iomega ZIP 100**, **ZIP 100 Plus** and **ZIP 250** drives have their own specific parallel port interface, which is always used regardless of the interface selected.
