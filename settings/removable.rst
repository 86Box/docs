|other_removable_devices| Other removable devices
=================================================

The **Other removable devices** page contains settings related to the emulated machine's additional removable storage drives.

|mo| |rdisk_tab| |tape| |md| MO / Removable disk / Tape / MD DATA drives
------------------------------------------------------------------------

Magneto-Optical, removable disk, tape and Sony MD DATA (data MiniDisc) drives can be attached to the emulated machine, limited only by the amount of channels available on its storage buses. Each type of drive has its own tab. Drives are grouped by the :doc:`storage controller <storage>` they're attached to; those listed under *No controller* are not accessible, as no controller is available for their storage bus.

Use the *Add...* and *Remove* buttons to add drives to or remove drives from the list. Select a drive and press *Properties*, or double-click it, to change its settings:

* **Bus:** storage bus to attach the drive to. ATAPI (IDE), SCSI and LPT are supported, depending on the drive model. For tape drives, FDC (floppy-based tape) is also supported. MD DATA drives are SCSI only.
* **Channel**/**ID:** where to attach the drive on the selected storage bus. See :ref:`settings/hdd:Adding a new disk` for more information on IDE channels and SCSI IDs, and :ref:`settings/floppycdrom:Parallel port interfaces` for more information on the LPT bus.
* **Type**: drive model to identify as. A list of drive models to choose from is provided; click |clear| to search for models by name. Each model supports different types of media, while the *86BOX* models support all types.

.. note:: The **LPT** bus requires the specified parallel port to be :ref:`enabled <settings/ports:LPT1-4>` and not in use by a :ref:`PLIP network device <settings/network:Adapter>`, :doc:`hard disk <hdd>`, :ref:`CD-ROM drive <settings/floppycdrom:|cdrom| CD-ROM drives>` or :ref:`other parallel device <settings/ports:LPT1-4>`.

MO, removable disk, tape and MD DATA images can be inserted and removed through the :ref:`status bar <usage/statusbar:|rdisk| |zip| |jaz| |syquest| |mo| |tape| |md| Removable disk, MO, tape and MD DATA drives>` or :ref:`Media menu <usage/menubar:Media>`.
