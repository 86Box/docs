|network| Network
=================

The **Network** page contains settings related to the emulated machine's network connectivity.

|network| Adapter 1-4
---------------------

Network interface cards to emulate. Up to 4 independent network cards are supported.

Mode
^^^^

Network emulation mode to use on this card. See :doc:`../hardware/network` for more information on these. The following modes are supported:

* **Null Driver:** emulate an empty network. All packets are dropped.
* **SLiRP:** creates a private network with a virtual router. Similar to the **NAT** mode on other emulators and virtualizers.
* **PCap:** connects directly to a host network adapter. Similar to the **Bridge** mode on other emulators and virtualizers.
* **VDE:** attaches to a virtual switch created by :ref:`hardware/network:VDE`. Only available on Linux and macOS hosts.
* **TAP:** creates or attaches to a virtual bridge or attaches to an existing TAP interface, through :ref:`hardware/network:TAP`. Only available on Linux hosts.
* **Local Switch:** creates or attaches to a :ref:`virtual switch <hardware/network:Local Switch>` which automatically connects 86Box machines running on the same host and other hosts on the same network.

.. note:: If PCap mode is not listed, make sure PCap is :ref:`enabled on your host and a supported network connection is present <hardware/network:PCap>`.

Adapter
^^^^^^^

Network card to emulate. Only cards supported by the machine's expansion buses will be listed. Click |clear| to search for cards by name or bus.

The *Configure* button opens a new window with settings specific to the selected network card, such as the MAC address for Ethernet cards, and the I/O port and IRQ for ISA cards.

.. note::
  * On most Ethernet cards, the MAC address is partially configurable and always prefixed by an `Organizationally Unique Identifier <https://en.wikipedia.org/wiki/Organizationally_unique_identifier>`_ belonging to the card's manufacturer, such as ``00:E0:4C`` for Realtek; while on some generic cards, the full MAC is configurable.
  * The **PCap** mode requires an *Interface* to be selected; the network card is not usable if it is set to *None*.
  * The **[LPT]** network adapters require a parallel port (LPT1 by default) not in use by :ref:`other parallel devices <settings/ports:LPT1-4>`; PLIP no longer requires the separate PLIP parallel device from previous 86Box versions.
  * The PLIP adapter is compatible with the DOS ``plip.com`` packet driver and the Linux ``plip`` driver; it is not compatible with the Windows Direct Cable Connection feature or any other parallel port networking implementations.
  * The **modem** is now a serial port device, which can be selected on the :ref:`Ports page <settings/ports:COM1-4>`. Any modems configured as a network adapter on previous 86Box versions are automatically moved to their respective serial ports.
  * **PC Card** network adapters are configured through the :doc:`PCMCIA page <pcmcia>`.

Options
^^^^^^^

Settings for the network emulation mode selected above. Only settings relevant to the selected mode will be shown.

* **Receive IPv4 and ARP as 802.3 LLC/SNAP:** use IEEE 802.3 framing for packets received through **SLiRP** mode. See :ref:`hardware/network:SLiRP 802.3 framing` for more information.
* **Subnet:** private network address to use in **SLiRP** mode. See :ref:`hardware/network:SLiRP network address` for more information.
* **Port Forwarding:** open a window for configuring port forwarding in **SLiRP** mode. See :ref:`hardware/network:SLiRP port forwarding` for more information.
* **TFTP folder** / **Boot file:** provide files for network booting and other purposes through a TFTP server in **SLiRP** mode. See :ref:`hardware/network:SLiRP TFTP server` for more information.
* **Interface:** host network adapter to use in **PCap** mode.
* **VDE Socket:** virtual switch socket path to use in **VDE** mode. See the :ref:`VDE setup guide <hardware/network:VDE>` for more information.
* **TAP Bridge Device:** virtual bridge name, or ``tap:`` followed by the name of an existing interface, to use in **TAP** mode. See :ref:`hardware/network:TAP` for more information.
* **Shared secret:** set a password to isolate networks in **Local Switch** mode. See :ref:`hardware/network:Shared secret` for more information.
* **Hub Mode:** listen to every packet going through the network in **Local Switch** mode. See :ref:`hardware/network:Hub Mode` for more information.
