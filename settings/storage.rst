|storage_controllers| Storage controllers
=========================================

The **Storage controllers** page contains settings related to the emulated machine's disk drive controllers.

.. note:: The **Vision Systems LBA Enhancer** previously available here is now an ISA ROM card, which can be enabled through the :ref:`Other peripherals page <settings/peripherals:|isa_rom| ISA ROM Cards>`.

|general_storage_controllers| General
-------------------------------------

Floppy drive controller
^^^^^^^^^^^^^^^^^^^^^^^

Floppy disk drive controller card to emulate. Only cards supported by the machine's expansion buses will be listed. Click |clear| to search for cards by name or bus. Selecting a controller is not required, unless you wish to use one of the add-on controllers for adding high-density 1.44M floppy support to XT machines.

The BIOS option ROM address used by the selected controller can be configured through the *Configure* button.

CD-ROM controller
^^^^^^^^^^^^^^^^^

Standalone CD-ROM controller card to emulate. Only cards supported by the machine's expansion buses will be listed. Click |clear| to search for cards by name or bus. These cards provide vendor-specific CD-ROM interfaces beyond :ref:`ATAPI (IDE) <settings/storage:Hard disk controllers>` or :ref:`SCSI <settings/storage:|scsi_controllers| SCSI controllers>`.

The I/O port, IRQ and DMA used by the selected controller (where applicable) can be configured through the *Configure* button.

.. note:: Many sound cards provide their own CD-ROM interface, which can be enabled and configured through the *Configure* button next to the respective card on the :ref:`Sound page <settings/sound:Sound card #1-#4>`. Using such an interface does not require selecting a controller here.

Hard disk controllers
^^^^^^^^^^^^^^^^^^^^^

MFM, RLL, XTA, SASI, ESDI or IDE hard disk drive controller cards to emulate. Up to 4 controller cards are supported. Only cards supported by the machine's expansion buses will be listed. Click |clear| to search for cards by name or bus. On machines equipped with an on-board disk controller, the *Internal device* option for controller #1 enables the on-board controller; this is not required for machines with on-board IDE.

The *Configure* buttons open a new window with settings specific to the corresponding controller card, such as the I/O port and IRQ for ISA cards.

.. note:: The **tertiary and quaternary IDE controllers** are now selectable here, replacing the previous separate options for each. A warning is displayed upon saving the settings if any controllers cannot be used due to an IDE channel conflict with other devices. These controllers are not Plug and Play compliant by default, potentially requiring manual configuration of the emulated operating system, and may not be bootable; see :doc:`../hardware/ideterqua` for more information.

Turbo IDE
^^^^^^^^^

Enable to bypass bus speed limits on emulated IDE devices. Any limits set by :ref:`hard disk model presets <settings/hdd:Model and audio>` or :ref:`CD-ROM drive speeds <settings/floppycdrom:|cdrom| CD-ROM drives>` still apply.

Cassette
^^^^^^^^

Enable IBM cassette tape emulation. Only available on machines with a cassette port. The cassette deck can be controlled through the :ref:`status bar <usage/statusbar:|cassette| Cassette deck>` or :ref:`Media menu <usage/menubar:Media>`.

|scsi_controllers| SCSI controllers
-----------------------------------

SCSI host bus adapter cards to emulate. Up to 4 SCSI cards are supported. Only cards supported by the machine's expansion buses will be listed. Click |clear| to search for cards by name or bus. On machines equipped with an on-board SCSI controller, the *Internal device* option for controller #1 enables the on-board controller.

The *Configure* buttons open a new window with settings specific to the corresponding SCSI card, such as the I/O port and IRQ for ISA cards.

SCSI bus order
^^^^^^^^^^^^^^

Each controller provides one or more SCSI buses, which are numbered starting from 0 in the following order:

1. The machine's on-board SCSI controller, if enabled;
2. Sound cards with a SCSI interface, on-board first;
3. Network cards with a SCSI interface, such as the **AMD PCnet-SCSI**;
4. SCSI controllers #1 to #4 selected on this page;
5. The :ref:`USB mass storage device <settings/ports:Mass storage>`;
6. SCSI :ref:`PC Cards <settings/peripherals:|pcmcia| PCMCIA>`.

The storage device pages display which controller corresponds to each bus when selecting a SCSI ID.
