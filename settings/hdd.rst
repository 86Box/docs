|hard_disk| Hard disks
======================

The **Hard disks** page contains settings related to the emulated machine's fixed disks.

Hard disk list
--------------

All hard disks attached to the emulated machine are listed, grouped by the :doc:`storage controller <storage>` they're attached to. Disks listed under *No controller* are not accessible, as no controller is available for their storage bus. The following information is displayed:

* **Channel:** storage bus the disk is attached to, as well as the disk's bus channel or ID.
* **File:** name of the disk image file.
* **Geometry:** number of cylinders, heads and sectors.
* **Size:** disk size in MiB.

Move your mouse cursor over a disk to see additional information, such as its full file path, :ref:`emulated model profile <settings/hdd:Model and audio>` and image format.

Select a disk on the list and press *Properties*, or double-click it, to change its bus, channel or ID, model and audio settings.

Model and audio
---------------

The *Model* box on a hard disk's *Properties* window determines the **disk model** to emulate. Click |clear| to search for models by name or bus. The size and CHS parameters of the real disk are displayed next to each specific model. Model profiles adjust the disk's identification data, as well as its performance according to rotation speed, physical layout and cache size. Generic profiles adjust performance to match an average period-correct disk, while the **RAM Disk** profile runs the disk as fast as the host can manage.

The *Configure* button next to the *Model* box allows for changing the disk's identification data (brand, model and revision) when a generic profile is selected on an IDE, SCSI or LPT disk.

Additionally, the *Audio* box allows for emulating the mechanical sounds of a real hard disk drive. A list of drive models to choose from is provided, according to the selected model's spindle speed; the *None* option disables these sounds.

.. note:: The *Audio* option is only available if the :ref:`asset pack <usage/roms:Asset pack>` is installed.

Adding a new disk
-----------------

The *Add new...* button opens a new window allowing you to create a new hard disk image file.

* **File name:** where to save the disk image file. See :ref:`hardware/diskimages:Hard disk images` for a list of supported image formats.
* **Cylinders/Heads/Sectors:** CHS parameters for the disk image. These boxes control the *Size (MB)* box below.
* **Sector size:** size of each sector in bytes. This is automatically set to 256 bytes for HDI images on the SASI bus of a :ref:`NEC PC-98 <pc98>` machine, or 512 bytes for any other new image.
* **Size (MB):** the disk image's size in MB. This box controls the *Cylinders*, *Heads* and *Sectors* boxes above. There are limits to how big a hard disk image can be; see :ref:`hardware/diskimages:Hard disk size limits` for more information.
* **Type:** list of common disk sizes. Selecting one of these fills in the CHS parameters above.
* **Bus:** storage bus to attach the disk to. The **LPT** bus corresponds to an external drive connected to the parallel port.
* **Channel**/**ID:** where to attach the disk on the selected storage bus. Each channel/ID also displays the :doc:`storage controller <storage>` it is backed by. Channels/IDs that are already in use or not backed by any controllers cannot be selected.

  * On IDE disks, the first number corresponds to the IDE channel, and the second number corresponds to the Master/Slave position. Additional channel numbers are available if :ref:`IDE controller cards <settings/storage:Hard disk controllers>` which provide them are installed:

    +-----+----------+------+
    |Value|Channel   |Device|
    +=====+==========+======+
    |0:0  |Primary   |Master|
    +-----+----------+------+
    |0:1  |Primary   |Slave |
    +-----+----------+------+
    |1:0  |Secondary |Master|
    +-----+----------+------+
    |1:1  |Secondary |Slave |
    +-----+----------+------+
    |2:0  |Tertiary  |Master|
    +-----+----------+------+
    |2:1  |Tertiary  |Slave |
    +-----+----------+------+
    |3:0  |Quaternary|Master|
    +-----+----------+------+
    |3:1  |Quaternary|Slave |
    +-----+----------+------+
   
  * On SCSI disks, the first number corresponds to the SCSI bus, and the second number corresponds to the SCSI ID within that bus. Buses are numbered according to the :ref:`SCSI bus order <settings/storage:SCSI bus order>`; if only SCSI controller cards providing a single bus each are installed, the numbers correspond to the following controllers:

    +-----+------------+-------+
    |Value|Controller  |SCSI ID|
    +=====+============+=======+
    |0:00 |Controller 1|0      |
    +-----+            +-------+
    ||vel||            ||vel|  |
    +-----+            +-------+
    |0:15 |            |15     |
    +-----+------------+-------+
    |1:00 |Controller 2|0      |
    +-----+            +-------+
    ||vel||            ||vel|  |
    +-----+            +-------+
    |1:15 |            |15     |
    +-----+------------+-------+
    |2:00 |Controller 3|0      |
    +-----+            +-------+
    ||vel||            ||vel|  |
    +-----+            +-------+
    |2:15 |            |15     |
    +-----+------------+-------+
    |3:00 |Controller 4|0      |
    +-----+            +-------+
    ||vel||            ||vel|  |
    +-----+            +-------+
    |3:15 |            |15     |
    +-----+------------+-------+

  * On MFM/RLL, SASI, XTA and ESDI disks, the second number is 0 for the first drive on the controller, and 1 for the second drive.
  * On LPT disks, both the parallel port and the interface chip used by the external drive are specified. See :ref:`settings/floppycdrom:Parallel port interfaces` for more information.

* **Model:** :ref:`model profile <settings/hdd:Model and audio>` to use for the disk. A list of drive models to choose from is provided; click |clear| to search for models by name or bus.
* **Image Format:** file format to use for the disk image. Differencing formats will ask you to select a parent image, which provides the disk's initial contents and size; all changes are written to the new image, while the parent is not modified.
* **Allocation:** how to reserve disk space on the host system for a raw, HDI or HDX image:

  * **Sparse:** create the image instantly, only taking up disk space as data is written to it. Requires a host file system with support for sparse files, such as NTFS, APFS, ext4 or Btrfs.
  * **Preallocated:** reserve all of the required disk space ahead of time.
  * **None:** write the entire image with zeros, which may take a long time.

* **Block Size:** size of each dynamic data block in a dynamic or differencing VHD image. The default 2 MB is ideal in most cases.
* **Cluster size:** size of each data cluster in a QCOW2 image. The default 64 KiB is ideal in most cases.

Press the *OK* button to create the disk image file, or *Cancel* to close the window without adding the disk.

Adding an existing disk
-----------------------

The *Add existing...* button opens a similar window to the *Add new...* button, except that it lets you select an existing disk image file. The CHS parameters are guessed from the image's file size, or the file header if the image is of a format which contains a header.

After selecting the image file and checking if the parameters are correct, select the *Bus* and *Channel*/*ID* for the hard disk and press *OK* to add it. Press *Cancel* to close the window without adding the disk.

Using physical disks
^^^^^^^^^^^^^^^^^^^^

Real disks connected to the host system can be attached to the emulated machine, as long as they meet the :ref:`131071 MB size limit and any other limits set by the emulated hardware <hardware/diskimages:Hard disk size limits>`. Use the *Add existing...* button and set *File name* to:

* **Windows:** ``\\.\PhysicalDriveX`` where ``X`` is the disk number displayed in the Disk Management (``diskmgmt.msc``) tool.
* **Linux:** full path to the disk's block device, ``/dev/sdb`` for example.

The *Cylinders*, *Heads*, *Sectors* and *Size (MB)* parameters are set automatically when *OK* is pressed.

.. note::
  * You must have the correct permissions to access the raw physical disk. This entails running 86Box as administrator on Windows and adjusting block device permissions on Linux.
  * Any partitions on the disk must be unmounted to prevent data corruption. On Windows, use Disk Management to unmount the disk by right-clicking it and selecting *Offline* (not available on removable drives) or by removing the drive letters from all of its partitions.

Removing a disk
---------------

Select a disk on the list and press *Remove* to remove it.
