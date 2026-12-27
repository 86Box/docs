EISA configuration
==================

EISA machines and adapters require configuration in the emulated machine,
in addition to selecting devices in the 86Box settings. The firmware uses
the saved configuration to assign resources and enable adapters at startup.
Selecting a card does not by itself complete this step.

This page covers the Tyan S1437 and Micronics M5Pe in the development branch.
Both are machines with a single physical CPU socket. Availability depends
on the version of 86Box and its ROM set.

Before configuring a machine
----------------------------

Obtain an EISA configuration utility suitable for the selected system and
the original configuration files for the system board and adapters. EISA
configuration files have a ``.CFG`` extension; some devices also require
an ``.OVL`` file. A board file from a different model is not a substitute
for the file requested by the utility.

Use a separate writable utility disk image for each machine. Utilities can
save configuration backups or temporary files on their diskette. Do not
mount the same writable utility image in multiple running machines.

The following combination was checked on each machine:

.. list-table:: Example configuration
   :class: literal-table
   :header-rows: 1
   :widths: 30 35 35

   * - Setting
     - Tyan S1437
     - Micronics M5Pe
   * - System board ID
     - ``TYN0001``
     - ``MIC0005``
   * - SCSI adapter
     - Adaptec AHA-274x, Wide model
     - Adaptec AHA-274x, Wide model
   * - Adapter BIOS
     - 2.11 EDD
     - 2.11 EDD
   * - SCSI EISA slot
     - 1
     - 1
   * - AHA-274x floppy controller
     - Enabled
     - Disabled; use the onboard controller
   * - Network adapter
     - 3Com Fast EtherLink EISA 3C597-TX
     - 3Com Fast EtherLink EISA 3C597-TX
   * - Network EISA slot
     - 2
     - 2

The tested adapter IDs are ``ADP7771`` and ``TCM5970``. Their configuration
files are ``!ADP7771.CFG`` and ``!TCM5970.CFG``. Keep any overlay requested
by the utility available as well.

Saving the configuration
------------------------

#. Configure the virtual floppy drive and the chosen cards in 86Box. Use
   distinct, valid EISA slot numbers for the adapters.
#. Start the machine and enter its firmware Setup. Save the correct floppy,
   memory and other system settings. A machine with empty CMOS may require
   confirmation during this initial preparation.
#. Boot the utility diskette. Verify that the utility identifies the system
   board and the adapters in their intended slots.
#. Load the appropriate CFG and OVL files, resolve resource conflicts and
   save the configuration using the utility. Retain the machine's saved
   nonvolatile state along with its 86Box configuration.
#. Eject the utility diskette, shut down the emulated machine and start it
   again. Check that POST completes without requesting configuration and
   that the SCSI option ROM detects the attached disk.
#. Boot an operating system with drivers for the selected adapters. Check
   disk reads and writes and network traffic in both directions.

Use a utility that actually enables the cards on the chosen board. In a
Micronics M5Pe test with Phoenix M5PE-06 firmware, AMISCU 3.40 saved a
configuration but the 3C597 remained disabled at the next boot. Configuring
the same cards with Micro Computer Systems ``CF.EXE`` and the original
``!MIC0005.CFG`` enabled the adapter and allowed network transfers.
Successfully saving a file is therefore not sufficient validation.

Troubleshooting
---------------

* A missing system-board CFG prevents a complete configuration. Obtain the
  requested file for that board; do not rename another board's CFG to match.
* If an operating system detects an EISA adapter as disabled, revisit the
  utility, its board file and the saved resource assignments before changing
  the operating-system driver.
* Avoid enabling two floppy controllers for the same resources. The example
  above uses the Adaptec controller on the S1437 and the onboard controller
  on the M5Pe.
* Reconfigure after changing EISA adapters or slot assignments. Keep backups
  of working machine and utility-disk state before experimenting.

These examples validate POST, SCSI boot, disk transfers and network traffic.
They do not establish support for other boards, every adapter variant,
SMP, or the full 16-bit Wide SCSI data path. The test disk negotiated an
8-bit SCSI transfer width with the Wide adapter.
