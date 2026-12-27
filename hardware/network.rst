Networking
==========

86Box supports different connection modes for the :doc:`emulated network cards <../settings/network>`. The specific details on these connection modes and network emulation as a whole are outlined on this |page|.

Null Driver
-----------

Default mode. The selected network card will be available to the emulated machine, but any packets sent through it will be dropped.

In this mode, the network card will default to a disconnected cable on startup; if the cable is connected through the :ref:`status bar <usage/statusbar:|network| Network>` or :ref:`Media menu <usage/menubar:Media>`, cards with link state detection support will report a connection, but packets will still be dropped.

SLiRP
-----

SLiRP creates a private network with a virtual router, allowing the emulated machine to reach the host, its network and the Internet; on the other hand, the host and other devices on its network cannot reach the emulated machine, unless :ref:`port forwarding <hardware/network:SLiRP port forwarding>` is configured. This is similar to the **NAT** mode on other emulators and virtualizers.

The virtual router provides automatic IP configuration to the emulated machine through DHCP. If that is not an option, use the following static IP settings, replacing *x* with 2, 3, 4 or 5 for the first, second, third or fourth network card to use SLiRP respectively, or with the next number after any such network cards if using a :ref:`modem <hardware/network:Modem>`:

* **IP address:** 10.0.\ *x*\ .15
* **Subnet mask:** 255.255.255.0
* **Default gateway:** 10.0.\ *x*\ .2
* **DNS server:** 10.0.\ *x*\ .3

The host can be reached through IP address 10.0.\ *x*\ .2, while other devices on the host's network can be reached through their normal IP addresses. Advanced users can :ref:`override the private network's address <hardware/network:SLiRP network address>`.

.. note:: SLiRP is only capable of routing TCP and UDP traffic, with limited ICMP ping support. Other protocols such as IPX and NetBEUI can only be used with the other network modes.

SLiRP network address
^^^^^^^^^^^^^^^^^^^^^

The private network provided by SLiRP can be moved to any /24 IPv4 block by changing the *Subnet* box on the :ref:`network settings <settings/network:Options>`. Only the first three octets of the address are specified; the default subnet is used if this box is left blank.

This is especially useful to reach LAN resources, if the default 10.0.2, 10.0.3, 10.0.4, or 10.0.5 subnets conflict with those used on your home network and you wish to access the resources on said network.

The host addresses within the custom network cannot be changed; for instance, if the subnet is configured to 192.168.86, then the emulated machine's IP will be 192.168.86.15, using the same rules specified in the previous section.

.. note:: It is **strongly** advised that custom subnets stay within the reserved private-use ranges of IPv4 as specified in `RFC 1918 <https://www.rfc-editor.org/info/rfc1918/>`_.  These subnet ranges are 10.0.0.0/8, 172.16.0.0/12, and 192.168.0.0/16.  Using subnets outside of these ranges may impact the ability to access Internet resources. Loopback (127.x.x) and multicast (224.x.x and above) addresses are not accepted.

SLiRP port forwarding
^^^^^^^^^^^^^^^^^^^^^

Port forwarding allows the host system and other devices on its network to access TCP and UDP servers running on the emulated machine.

Press the *Port Forwarding...* button on the :ref:`network settings <settings/network:Options>` to open the port forwarding window, which allows for adding up to 64 port forwards to each network card. For each port forward, you must define a protocol type of TCP or UDP, as well as an external port and internal port.  External ports are what non-86Box processes and computers access the resource by, while the internal port is what the guest operating system initiates the connection on.  External ports below 1024 are not bindable on non-Windows operating systems as non-root users.

The host system can access forwarded ports through 127.0.0.1 or its own IP address, while other devices on the network can access them through the host's IP address.

.. note:: The emulated machine's IP address must end in .15 (the default IP provided through DHCP) for port forwarding to work.

SLiRP TFTP server
^^^^^^^^^^^^^^^^^

SLiRP can provide files from a host folder to the emulated machine through a built-in **read-only** TFTP server, for booting an operating system from the network or for transferring files. This server is only available on Ethernet network cards.

* **TFTP folder:** host folder to provide files from. The TFTP server is disabled if this box is left blank.
* **Boot file:** name of the file to boot from, relative to the TFTP folder. The file is announced through DHCP to network cards with a boot ROM. Leave this box blank if network booting is not required.

The server can be reached through IP address 10.0.\ *x*\ .2, or the equivalent address on a :ref:`custom subnet <hardware/network:SLiRP network address>`.

SLiRP 802.3 framing
^^^^^^^^^^^^^^^^^^^

Check *Receive IPv4 and ARP as 802.3 LLC/SNAP* to have SLiRP send packets to the emulated machine with IEEE 802.3 LLC/SNAP framing instead of the standard Ethernet II framing. This should only be used for the few operating systems and network drivers which require this kind of framing.

PCap
----

PCap connects directly to one of the host's network adapters. The emulated machine must be configured as if it were a real machine on your network. This is similar to the **Bridge** mode on other emulators and virtualizers.

On Windows hosts, this mode requires `Npcap <https://npcap.com/>`_ to be installed with **WinPcap API-compatible Mode enabled** (or use another WinPcap-compatible driver), or the correct permissions to be set for accessing ``pcap`` on Linux or ``bpf`` on macOS hosts. **Only wired Ethernet network connections** are compatible; Wi-Fi and other connections will not work at all, as they do not allow PCap to listen for packets bound to the emulated card's MAC address.

.. note:: PCap is not supported on the **Linux AppImage**, as the ``cap_net_raw`` and ``cap_net_admin`` permissions cannot be passed through to it. Extracting the AppImage or running it as root is not recommended.

Private PCap network
^^^^^^^^^^^^^^^^^^^^

If you have an incompatible network connection on your host system (such as Wi-Fi), or if you wish to connect the emulated machine to the host without also connecting it to your network, a private network can be created with PCap in one of two ways:

* Install and configure the *Microsoft KM-TEST Loopback Adapter* included with Windows.

  * Guides on how to install this adapter are available online.
  * The adapter alone only provides a direct connection to the host, with no DHCP server, therefore requiring manual IP configuration on both the host and the emulated machine.
  * Windows' *Internet Connection Sharing* feature can be used to connect the emulated machine to the host's network and the Internet, with DHCP for automatic IP configuration, similarly to SLiRP but with the added benefit that the host can reach the emulated machine without port forwarding.

    * Port forwarding can be performed through Internet Connection Sharing's *Settings*.

* If VMware is installed, use one of the VMnet adapters included with it.

  * *VMnet1* (Host-only) connects to the host only.
  * *VMnet8* (NAT) connects to the host, its network and the Internet.

    * Port forwarding can be performed through the Virtual Network Editor's *NAT Settings*.

Local Switch
------------

The local switch is a virtual Ethernet switch which uses multicast networking to **automatically connect** multiple 86Box machines running on the same host and on other hosts connected to the same real network; these machines can then communicate with each other as if they were connected through an `actual switch <https://en.wikipedia.org/wiki/Network_switch>`_.

Unlike :ref:`hardware/network:VDE` and :ref:`hardware/network:TAP`, the switch works on **all host operating systems** supported by 86Box, and is **fully plug-and-play** with no configuration required on the host side :ref:`in most cases <hardware/network:Troubleshooting>`. However, it only provides connectivity between machines, so connecting to an external network and the Internet requires a machine running router software with two network cards: one connected to the switch and the other connected to the external network through :ref:`hardware/network:SLiRP`, :ref:`hardware/network:PCap` or other means.

Shared secret
^^^^^^^^^^^^^

The shared secret :ref:`option <settings/network:Options>` allows for isolating virtual networks by setting a password. An emulated network card configured with a shared secret can **only** communicate with other emulated network cards set to the same shared secret, even if the machines are running on hosts connected to the same real network. This allows for different users on a shared real network to have their own separate virtual networks, for instance.

.. important:: Shared secrets only provide basic isolation, without additional security nor privacy. Packets are sent in plain text, and therefore they can be captured and spoofed by network analysis tools or by modifying the 86Box source code.

Hub Mode
^^^^^^^^

The hub mode :ref:`option <settings/network:Options>` turns the local switch into an `Ethernet hub <https://en.wikipedia.org/wiki/Ethernet_hub>`_. In this mode, also referred to as *promiscuous mode*, the emulated network card will listen in to **all packets** sent through the switch, including those not bound to the card's MAC address. Due to the performance impact, enabling hub mode is only recommended for specific applications such as packet sniffing.

Troubleshooting
^^^^^^^^^^^^^^^

If you're having trouble getting machines to communicate with each other through the local switch only (while other modes work), follow this checklist:

* All machines should be running on the **same 86Box version** to avoid incompatibilities.
* All machines must have the **same** :ref:`shared secret <hardware/network:Shared secret>` if one is set.
* All hosts must have a **single connection** to the **same network**.

  * A host with multiple interfaces and/or IPv4 addresses on the same network may cause issues related to packet duplication.
  * Connecting two hosts on separate networks through a third middle-man host is not supported.

* Any **firewalls** must allow traffic to UDP port 8086, with IP fragmentation, on multicast groups 239.255.86.86 (used if no shared secret is set) and 239.255.80.86 (used if a secret is set).
* Try connecting all hosts through a **wired connection**, as some routers have trouble handling multicast between Wi-Fi and wired devices, or even between Wi-Fi devices.
* If you use **enterprise switches**, try changing the *IGMP Snooping* option in their settings.

Interoperability
^^^^^^^^^^^^^^^^

If no :ref:`shared secret <hardware/network:Shared secret>` is set, the local switch uses a simple protocol which allows **other emulators and virtualizers** to connect to it. Currently only QEMU supports connecting to the switch.

QEMU
""""

QEMU 7.2 and newer can connect to the local switch through the ``dgram`` `network backend <https://www.qemu.org/docs/master/system/invocation.html#hxtool-5:~:text=%2Dnetdev%20dgram>`_ with options ``remote.type=inet,remote.host=239.255.86.86,remote.port=8086`` as shown in the example below. This requires starting QEMU from the command line, as ``dgram`` is **not available through front-ends** such as libvirt/virt-manager, Proxmox and UTM.

.. container:: toggle-always-show

    .. container:: toggle-header

        Example: starting an x86 machine with a PCnet network card connected to the local switch

    .. code-block:: none

        qemu-system-x86_64 \
            -device pcnet,netdev=net0 \
            -netdev dgram,id=net0,remote.type=inet,remote.host=239.255.86.86,remote.port=8086 \
            # add other options, and on Windows replace \ with ^

Technical details
"""""""""""""""""

Applications can connect to the switch by sending and receiving raw Ethernet frames as UDP datagrams on multicast group 239.255.86.86 port 8086. If a shared secret is set, multicast group 239.255.80.86 is used instead, and each frame is prefixed by a 32-byte SHA3-256 hash of the secret string. Unicast and broadcast are currently not supported in normal operation and only used as a fallback on network interfaces flagged as non-multicast-capable by the operating system.

VDE
---

`Virtual Distributed Ethernet <https://github.com/virtualsquare/vde-2>`_ is a virtual Ethernet switch system for connecting different applications such as 86Box to each other. See `VDE Basic Networking <http://wiki.virtualsquare.org/#/tutorials/vdebasics>`_ for a brief overview.

.. note:: VDE is only available on **Linux** and **macOS** hosts.

One of VDE's core concepts is the *plug*. 86Box allows for *plug*\ ging an emulated machine into a virtual switch created by VDE; this virtual layer 2 switch is capable of carrying any Ethernet-based protocols such as IP and IPX.

Installing VDE tools
^^^^^^^^^^^^^^^^^^^^

The VDE tools are required to create the virtual switch that 86Box attaches to with a virtual cable.

Linux
"""""

On Debian, Ubuntu and derivatives, VDE and some of its associated commands are split into different packages. Install the libraries and their associated tools:

.. code-block:: shell

  apt install libvdeplug2 vde-switch vde2

.. note:: Other distributions should have similar package names.

macOS
"""""

VDE is available through Homebrew or MacPorts.

.. code-block:: shell

  brew install vde

.. code-block:: shell

  port install vde2

Creating the virtual switch
^^^^^^^^^^^^^^^^^^^^^^^^^^^

Before connecting 86Box, a virtual switch must be created with the ``vde_switch`` tool.

.. code-block:: shell

  vde_switch --numports 8 --mgmt /tmp/vde.mgmt -s /tmp/vde.ctl

This command:

* Creates the *management* socket at ``/tmp/vde.mgmt``
* Creates the *control* socket at ``/tmp/vde.ctl``
* Sets the number of switch ports to 8 (default is 32)

Adding ``--daemon`` to the command will run ``vde_switch`` in the background.

Note the ``/tmp/vde.ctl`` path for the control socket, which is what should be provided in the :ref:`network settings <settings/network:Options>`.

.. note:: You can adjust the file paths or permissions as necessary. Refer to ``vde_switch -h`` for more information on available options.

Configuring 86Box for VDE
^^^^^^^^^^^^^^^^^^^^^^^^^

Go to the emulated machine's :doc:`network settings <../settings/network>` and select *VDE* as the mode for the emulated network card. Enter the *control* socket path, which is ``/tmp/vde.ctl`` for the example above, in the *VDE Socket* box.

Once these settings are saved, the machine should automatically connect to the VDE switch. Check the :ref:`status bar <usage/statusbar:|network| Network>` or :ref:`Media menu <usage/menubar:Media>` to make sure the emulated network cable is actually connected.

VDE switch status
^^^^^^^^^^^^^^^^^

The ``vdeterm`` command can be used to view the status of the virtual switch. It requires the path to the *management* socket (instead of the *control* socket) created alongside the switch; the command would be ``vdeterm /tmp/vde.mgmt`` for the example above.

Once in the command line, enter ``help`` to view a list of available commands. One helpful command is ``port/allprint`` which displays a list of all virtual switch ports and the processes attached to them:

.. code-block::

  vde[/tmp/vde.mgmt]: port/allprint

  Port 0001 untagged_vlan=0000 ACTIVE - Unnamed Allocatable
   Current User: myusername Access Control: (User: NONE - Group: NONE)
    -- endpoint ID 0003 module unix prog   : 86Box virtual card user=myusername PID=12345
  Success

In addition to ``vdeterm``, the command line interface can be accessed through ``vde_switch`` if it was started without the ``--daemon`` option, by pressing Enter on its terminal.

Other VDE features
^^^^^^^^^^^^^^^^^^

This guide only covers the basics of VDE. It provides many more useful features such as:

* Connecting virtual switches **across host machines** with ``vde_cryptcab``
* Bridging virtual switches with **network interfaces** to provide access to the Internet and other networks
* Connecting to **other emulators and virtualizers** with VDE support such as QEMU and VirtualBox
* Creating **VLANs and access control policies** which can be assigned to switch ports

TAP
---

TAP is a simpler method for connecting 86Box machines and other applications together without the complexity of :ref:`hardware/network:VDE`.

.. note:: TAP is only available on **Linux** hosts. Additionally, it is not supported on the **AppImage**, as the ``cap_net_raw`` and ``cap_net_admin`` permissions cannot be passed through to it. Extracting the AppImage or running it as root is not recommended.

The bridge name specified in the :ref:`network settings <settings/network:Options>` represents a virtual network: all applications set to the same bridge name will be connected to the same network. 86Box will automatically create the bridge if it doesn't already exist.

Alternatively, enter ``tap:`` followed by an interface name, such as ``tap:tap0``, to attach to an **existing TAP interface** instead of creating one. 86Box will not change the interface's state or add it to a bridge. If the interface belongs to the user running 86Box, the permissions mentioned above are not required. For example, to create an interface named ``tap0`` for the current user:

.. code-block:: bash

   $ sudo ip tuntap add dev tap0 mode tap user $USER
   $ sudo ip link set tap0 up

Modem
-----

The emulated modem can connect to the Internet through **PPP or SLIP dial-up**, **dial-out** to Telnet servers as a client, or receive **dial-in** calls as a server.

To use the modem, select the **Standard Hayes-compliant Modem** device on one of the :ref:`serial ports <settings/ports:COM1-4>`. Any standard modem driver can be used on the emulated operating system.

.. note:: The modem was previously listed as a network card rather than a serial device. Existing configurations are automatically updated.

.. important:: The :ref:`hardware/network:Telnet client`, :ref:`hardware/network:PPP` and :ref:`hardware/network:SLIP` modes cannot understand **country and area codes**, which are enabled by default on Windows. Check your dialing settings if you always get *no answer*, *busy* or *no carrier*.

The *Configure* button next to the serial port device provides these settings for a modem:

* **Serial Plug and Play:** allow for Plug and Play operating systems to automatically detect the modem as one of the selected standard types.
* **Telephone Tone Region:** country or region for the dial, ringing and busy tones. *Automatic* options follow the 86Box or host system language.
* **Handshake Modem Standard:** modulation used by the modem, from V.21 (300 bps) to V.92 (56 kbps). This determines the connection speed as well as the handshake sounds. *Automatic* selects a standard according to the serial port's speed. Sounds are provided by a modified `v90modem <https://github.com/cryan209/v90modem>`_ library.
* **TCP/IP listening port:** TCP port number used for the :ref:`hardware/network:Telnet server` to receive dial-in connections, or ``0`` to disable dial-in.
* **Phonebook File:** text file containing a list of phone numbers and the addresses they should connect to. Format is one entry per line (up to 256 entries), with the phone number, followed by a space or tab, followed by the address to connect to.
* **Telnet emulation:** handle Telnet protocol sequences instead of passing them through the modem. If this option is off, then a raw connection is established.
* **Connection Type:** protocol to use for dial-up networking. **PPP** is the default and recommended option for most operating systems, while **SLIP** and **CSLIP** (with header compression) are available for older software.
* **Username** / **Password:** credentials required for dial-up networking. If both are left blank, any credentials are accepted.
* **PPP Compression and Encryption:** *Automatic* accepts any compression and encryption settings requested by the operating system, *Off* disables them, and *Require MPPE* only accepts connections with Microsoft Point-to-Point Encryption.
* **PPP Multilink Group:** name shared between multiple modems for combining them into a single, faster connection.
* **PPP Primary** / **Secondary DNS Server:** override the DNS servers provided to the operating system.
* **PPP Callback:** offer or require a call back from the server to the modem, for testing Microsoft's callback functionality.
* **Caller ID between emulator instances:** send and receive caller ID information when calling another 86Box machine. Must be enabled on both machines.
* Other settings are intended for advanced users.

.. note::
  * Telnet emulation must be **on** for connecting to some Telnet servers which require option negotiation, and **off** for connecting two 86Box machines or other binary applications.
  * Dialing and handshake sounds are played through the emulated machine's audio output. These can be disabled through the modem's volume or speaker settings on the emulated operating system, or with the ``ATM0`` command.

PPP
^^^

Dial number ``0.0.0.0``, ``0000`` or ``000000000000`` (twelve zeros) with the **Connection Type** set to *PPP* to establish a **Point-to-Point Protocol (PPP)** dial-up network connection. This is the standard dial-up connection mode, supported by most operating systems.

The connection uses a private network provided by :ref:`hardware/network:SLiRP`, with IP addresses and DNS servers automatically configured. No network card is required, and :ref:`port forwarding <hardware/network:SLiRP port forwarding>` is not available.

Example configuration for Windows 98
""""""""""""""""""""""""""""""""""""

1. Open the *Connect to the Internet* desktop shortcut. Depending on your Windows region, this opens either the MSN setup wizard or the Internet Connection Wizard, which will in turn open the modem setup wizard to add a modem.
2. Check *Don't detect my modem; I will select it from a list* and click *Next*.
3. Select any of the standard modem types and click *Next*.
4. Select the serial port to which the modem is connected and click *Next*.
5. Wait for the modem to install and click *Finish*.
6. If you're on the MSN setup wizard, click *Lan/Manual* to switch to the proper Internet Connection Wizard.
7. Select *Connect using my phone line* and click *Next*.
8. Enter ``0000`` as the phone number and **uncheck** *Dial using the area code and country code*, then click *Next*.
9. Enter the username and password set on the modem's configuration. If those were not set, leave both boxes **blank** and click *Yes* on both warnings.
10. Set the connection name (or leave the default alone) and click *Next*.
11. Skip setting up an e-mail account and click *Next* then *Finish*.

To connect through dial-up, open Internet Explorer and click *Connect* when prompted.

SLIP
^^^^

Dial the same numbers as :ref:`hardware/network:PPP` above with the **Connection Type** set to *SLIP* or *CSLIP* to establish a **Serial Line Internet Protocol (SLIP)** dial-up network connection. This is a simpler protocol which predates PPP; the dialer software must be compatible with and configured for it.

SLIP does not provide automatic configuration, therefore, the IP and DNS addresses must be set **manually** according to :ref:`the SLiRP rules above <hardware/network:SLiRP>`. If no network cards are using SLiRP, these are 10.0.2.15 for IP and 10.0.2.3 for DNS.

On **Windows 98**, follow the example above for PPP, but on step 8, also click *Advanced...* and perform these changes:

* On the *Connection* tab, set the **connection type** to *SLIP (Serial Line Internet Protocol)* or *C-SLIP (Compressed SLIP)*, according to the modem's configuration.
* On the *Addresses* tab, set the IP and DNS addresses.
* Click *OK*.

When the *Terminal Screen* shows up while connecting, enter the username and password if those were set on the modem's configuration, then click *Continue* and the connection will be established.

Telnet client
^^^^^^^^^^^^^

Dial the ``address`` (defaults to port 23) or ``address:port`` of a Telnet server as a phone number to connect to it through the modem. Both IP addresses and DNS names are accepted.

For dialer software which does not support entering ``.`` or ``:`` as part of a phone number, alternative options are adding the address to the **Phonebook File** with a phone number of your choice, or specifying a zero-padded IP optionally followed by a port number, such as ``010176001086`` for ``10.176.1.86`` on the default port 23, or ``0101760010864321`` for ``10.176.1.86:4321``.

Telnet server
^^^^^^^^^^^^^

By setting the modem's **TCP/IP listening port** option, a **dial-in server** is started on that port, allowing a Telnet client or another application to dial into the emulated machine by connecting to the host on the specified port number. The modem rings as soon as a TCP connection is received by the listening server, although automatic answering only works while a program has the serial port open; the server will refuse connections if an incoming or outgoing call is already active, as call waiting is not emulated.

For games and other applications that support dial-in, a connection **between 86Box machines** can be established with this mode, by configuring the first machine to listen as a server, and having the second machine dial into the first one's IP and port.
