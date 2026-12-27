|pcmcia| PCMCIA
===============

The **PCMCIA** page contains settings related to the emulated machine's PC Card (PCMCIA) controller and the cards inserted into it.

|pcmcia_controller| Controller
------------------------------

PC Card bridge
^^^^^^^^^^^^^^

PC Card controller to emulate, as found in laptops and adapter cards for desktops. All controllers provide two sockets, labeled A and B. Only controllers supported by the machine's expansion buses will be listed. Click |clear| to search for controllers by name or bus. On machines equipped with an on-board PC Card controller, the *Internal device* option enables it.

The **Cirrus Logic CL-PD6722** and **Vadem VG-469** are ISA controllers compatible with the Intel 82365SL, which is supported by DOS card and socket services, Windows 95 and Linux, while the **Cirrus Logic CL-PD6729** is a PCI controller.

|pcmcia_socket| Socket A / B
----------------------------

Card
^^^^

PC Card to insert into each socket. Network and SCSI cards are available. Click |clear| to search for cards by name. The *Configure* button opens a new window with settings specific to the selected card.

On **SCSI cards**, drives are attached to the card's SCSI bus through their respective settings pages. See :ref:`settings/storage:SCSI bus order` for more information.

.. note:: PC Cards can be inserted and removed while the emulated machine is running, through the :ref:`status bar <usage/statusbar:|pcmcia| PC Cards>`. **CompactFlash** cards are only available through that menu, as they require an image file.

Mode / Options
^^^^^^^^^^^^^^

Network emulation mode to use on a **network card**, and the settings for that mode. The same :ref:`modes <settings/network:Mode>` and :ref:`options <settings/network:Options>` as the Network page are available. PC Card network adapters do not count towards that page's limit of 4 adapters.
