ROM set and assets
==================

86Box relies on a set of ROM dumps gathered from physical hardware to emulate it. This includes the system BIOS, as well as any option ROMs used by expansion cards. Additionally, some features require an :ref:`asset pack <usage/roms:Asset pack>` installed separately from the ROM set.

The ROM set and asset pack are organized into several directories for each device type, each of which contains futher subdirectories for each machine or device model or category.

.. note:: The expected file names of the ROM dumps and their locations within the set are hardcoded in the emulator. If you rename them or add your own dumps with different file names, the emulator will not be able to make use of them.

Search path
-----------

The emulator utilizes a search path mechanism to locate ROMs. By default, the following locations are considered:

1. ``roms`` subdirectory in the VM path
2. ``roms`` subdirectory in the same directory as the emulator executable
3. Platform-specific locations

A custom location can be specified by using the ``-R`` or ``--rompath`` command line argument, which then precedes any other considered locations.

.. rubric:: Command line arguments

The following command line arguments affect where ROMs are searched:

* ``-R`` or ``--rompath path``: adds ``path`` to the start of the search path. It can be given more than once, in which case the paths are searched in the order given. A relative path is relative to the current working directory.
* ``-P`` or ``--vmpath path``: sets the VM path, whose ``roms`` subdirectory is searched first after any ``-R`` paths.
* ``-C`` or ``--config file``, or the configuration file given as the last argument: when ``-P`` is not used, the VM path is the directory containing the configuration file. For example, ``86Box /path/to/vm/86box.cfg`` searches ``/path/to/vm/roms`` first. On 86Box 6.0 and older, the current working directory was used instead, so ``-P`` must be used for the ``roms`` subdirectory of the VM to be searched.
* ``-Z`` or ``--lastvmpath``: treats the last argument as the VM path instead of a configuration file.

.. tip:: The list of all paths searched when loading ROMs is printed to the log and standard output when 86Box starts.

.. rubric:: Windows

The following locations are searched on Windows:

1. ``%LOCALAPPDATA%\86Box\roms``
2. ``%PROGRAMDATA%\86Box\roms``

.. rubric:: Unix

86Box honors the XDG base directory specification on Linux and other Unix-compatible platforms. The following locations are searched:

1. ``$XDG_DATA_HOME/86Box/roms``
2. ``86Box/roms`` subdirectory in each path listed in ``$XDG_DATA_DIRS``
   
This usually resolves to ``~/.local/share/86Box/roms``, ``/usr/local/share/86Box/roms`` and ``/usr/share/86Box/roms`` (in order).

.. rubric:: macOS

The following locations are searched on macOS:

1. ``~/Library/Application Support/86Box/roms``
2. ``/Library/Application Support/86Box/roms``

.. note:: If 86Box cannot find any ROM dumps even after you extracted the set into one of the directories listed above, please make sure that the ``roms`` folder name does not contain a hidden extension. This can be fixed by selecting the folder in Finder, choosing *Get Info* in the context menu or the *File* menu, and renaming the folder in the *Name & Extension* section of the information window.

Roland MIDI ROMs
----------------

ROMs for Roland synthesizers are **not included** in the ROM set for copyright reasons, and must be obtained separately before you can use any of the Roland :ref:`MIDI output devices <settings/sound:MIDI Out Device>`.

For the **Roland MT-32**, **CM-32L** and **CM-32LN Emulation** devices, place the following files within the ROM set. A device will not be listed on the settings until its files are present.

.. list-table::
  :class: literal-table
  :header-rows: 1

  * - Device
    - Control ROM
    - PCM ROM

  * - Roland MT-32
    - ``sound/mt32/MT32_CONTROL.ROM``
    - ``sound/mt32/MT32_PCM.ROM``

  * - Roland MT-32 (New)
    - ``sound/mt32_new/MT32_CONTROL.ROM``
    - ``sound/mt32_new/MT32_PCM.ROM``

  * - Roland CM-32L
    - ``sound/cm32l/CM32L_CONTROL.ROM``
    - ``sound/cm32l/CM32L_PCM.ROM``

  * - Roland CM-32LN
    - ``sound/cm32ln/CM32LN_CONTROL.ROM``
    - ``sound/cm32ln/CM32LN_PCM.ROM``

The **Roland Sound Canvas** and **Roland synthesizers (88emu)** devices require both a CLAP plugin and respective ROMs. Follow the plugin's instructions to obtain the plugin and set up its ROMs. The plugin can be installed to a ``plugins`` directory within the ROM set, to any directory listed in the ``CLAP_PATH`` environment variable, or to one of the standard locations for CLAP plugins:

* **Windows:** ``%COMMONPROGRAMFILES%\CLAP`` or ``%LOCALAPPDATA%\Programs\Common\CLAP``
* **Linux:** ``~/.clap`` or ``/usr/lib/clap``
* **macOS:** ``~/Library/Audio/Plug-Ins/CLAP`` or ``/Library/Audio/Plug-Ins/CLAP``

Asset pack
----------

Some features also require an **asset pack**, which is included with release builds of 86Box downloaded from `GitHub <https://github.com/86Box/86Box/releases/latest>`_, as the ``assets`` folder inside the downloaded archive on Windows, or embedded within the application on Linux and macOS. It must be installed manually in other situations, such as when using :doc:`advanced builds </dev/builds>`.

Currently, the :ref:`floppy audio <settings/floppycdrom:|floppy_tab| Floppy drives>` and :ref:`hard disk audio <settings/hdd:Model and audio>` features require the asset pack to be installed.

The **same search path mechanism** :ref:`described above <usage/roms:Search path>` applies to the asset pack, but with a directory named ``assets`` instead of ``roms``. The ``-A`` or ``--assetpath`` command line argument can be used to specify a custom location.
