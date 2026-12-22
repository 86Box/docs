Menu bar
========

The menu bar located at the top of the 86Box window provides controls for the emulated machine as a whole, its display, and the 86Box user interface.

.. important:: On macOS, the **Exit** (Quit), **Preferences** and **About 86Box** options are found in the **86Box** application menu instead of the locations outlined here.

.. raw:: html

  <style>
    /* Note: li#... doesn't work on the first bullet point after any break, in which case use ul#... > li:first-child */
    li#pause {
      list-style: url("../_images/pause_small.png");
    }
    li#pause:hover {
      list-style: url("../_images/run_small.png");
    }
    li#fast-forward {
      list-style: url("../_images/fast_forward_small.png");
    }
    li#interpreter {
      list-style: url("../_images/interpreter_small.png");
    }
    li#interpreter:hover {
      list-style: url("../_images/recompiler_small.png");
    }
    li#hard-reset {
      list-style: url("../_images/hard_reset_small.png");
    }
    li#send-cad {
      list-style: url("../_images/send_cad_small.png");
    }
    li#send-cae {
      list-style: url("../_images/send_cae_small.png");
    }
    li#acpi-shutdown {
      list-style: url("../_images/acpi_shutdown_small.png");
    }
    li#power-off {
      list-style: url("../_images/stop_small.png");
    }
    ul#settings > li:first-child {
      list-style: url("../_images/settings_small.png");
    }
    ul#take-screenshot > li:first-child {
      list-style: url("../_images/take_screenshot_small.png");
    }
    li#take-raw-screenshot {
      list-style: url("../_images/take_raw_screenshot_small.png");
    }
    li#copy-screenshot {
      list-style: url("../_images/copy_screenshot_small.png");
    }
    li#copy-raw-screenshot {
      list-style: url("../_images/copy_raw_screenshot_small.png");
    }
  </style>

Action
------

* **Keyboard requires capture:** require the mouse to be captured for keypresses to be forwarded to the emulated machine. Enabling this option allows the use of keyboard combinations (such as Alt+Tab) on the host system while the 86Box window is focused.
* **Right CTRL is left ALT:** let the right Ctrl key act as a left Alt key, to simulate some special keyboards where the Alt key is located on the right side of the space bar.
* **Update mouse every CPU frame:** force the emulated mouse to send movements as fast as possible, ignoring any polling rate set by the emulated operating system.
* **Input device:** select whether the host mouse controls the emulated :ref:`mouse <settings/input:Mouse>` or :ref:`tablet <settings/input:Tablet>`. *Tablet (Crosshair)* also changes the host cursor to a crosshair. Only available when emulating a tablet.

  .. _pause:

* **Pause / Resume:** pause emulation of the machine. Select this option again to resume emulation. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`P` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to pause or resume emulation.
* **Fullscreen:** enter full screen mode. You can press :kbd:`Ctrl`\ +\ :kbd:`Alt`\ +\ :kbd:`Page Up` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to enter full screen mode or go back to windowed mode. The menu bar, :doc:`toolbar <toolbar>` and :doc:`status bar <statusbar>` are hidden by default in full screen mode; press :kbd:`Ctrl`\ +\ :kbd:`Alt`\ +\ :kbd:`Page Down` (also :ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to show or hide them.
* **Toggle on-screen display:** show or hide the :doc:`osd`. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`O` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to toggle the OSD.
* **Turbo:** press or release the turbo button on the emulated machine. The processor is slowed down to 4.77 MHz while this option is unchecked, for running games and other applications which are too fast otherwise. Only available on PC and XT-class machines with a processor faster than 4.77 MHz.

  .. _fast-forward:

* **Fast forward:** run the emulated machine at the highest speed your host system can handle. Uncheck this option to return to normal speed. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`F` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to control this option.

  .. _interpreter:

* **Force interpretation / Allow recompilation:** temporarily disable the :ref:`dynamic recompiler <settings/machine:Dynamic Recompiler>`. Uncheck this option to reenable the recompiler. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`I` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to control this option.

  .. _hard-reset:

* **Hard Reset:** force a reset of the emulated machine. Requires confirmation, which can be disabled by checking the *Don't show this message again* box. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`Shift`\ +\ :kbd:`F12` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to hard reset.
* **Hard reset into Setup:** force a reset of the emulated machine while holding the :kbd:`HELP` key, which is required to enter the setup menu. Only available on **NEC PC-98** machines equipped with a setup menu.

  .. _send-cad:

* **Ctrl+Alt+Del:** send a *Ctrl+Alt+Del* key combination to the emulated machine. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`F12` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to send that combination.

  .. _send-cae:

* **Ctrl+Alt+Esc:** send a *Ctrl+Alt+Esc* key combination to the emulated machine. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`F10` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to send that combination.
* **Send underscore:** type an underscore on the emulated machine, for host keyboards which lack the key corresponding to that character. Only available on **NEC PC-98** machines.
* **Non-maskable interrupt:** send an NMI to the emulated machine, for advanced users running debugging tools.

  .. _acpi-shutdown:

* **ACPI shutdown:** send a power button press to the emulated machine, allowing the operating system to shut down safely. Only available on machines with ACPI soft power off support. This option is replaced by **Suspend** on the IBM PC Convertible.

  .. _power-off:

* **Power off:** cut off power to the emulated machine and quit 86Box. Requires confirmation, as any unsaved data within the machine will be lost. Only available on macOS, where the equivalent **Exit** option below is moved to the application menu.
* **Exit:** quit 86Box. Requires confirmation, which can be disabled by checking the *Don't show this message again* box.

View
----

* **Hide toolbar:** hide the :doc:`toolbar <toolbar>` below the menu bar.
* **Hide status bar:** hide the :doc:`status bar <statusbar>` at the bottom of the window.
* **Main window monitor:** select which emulated monitor is displayed on the main window, if :ref:`multiple video cards <settings/display:Video #2-#4>` are configured.
* **Show non-primary monitors:** show or hide the windows for all other emulated monitors.
* **Non-primary monitors:** show or hide the window for each individual monitor.
* **Resizable window:** allow the 86Box window to be freely resized. Unchecking this option will also return the window to its normal size.
* **Remember size & position:** automatically save the 86Box window's size and position for this emulated machine.
* **Specify dimensions:** open a window where an exact size (in pixels) for the emulated display can be set. If checked, the *Lock to this size* box prevents changes in the emulated display's resolution from overriding the specified size.
* **Force 4:3 display ratio:** stretch the emulated display to a 4:3 aspect ratio, independently of the emulated machine's screen resolution.
* **Force machine display ratio:** stretch the emulated display to the emulated machine's original display aspect ratio, independently of its screen resolution. Only available on specific machines with special aspect ratios.
* **Fullscreen stretch mode:** select the picture mode to use when in full screen mode.

  * **Full screen stretch:** stretch the emulated display to completely fill the host display.
  * **4:3:** stretch the emulated display to a 4:3 aspect ratio, then scale it to fit the host display.
  * **Square pixels (keep ratio):** scale the emulated display to fit the host display, without changing the aspect ratio.
  * **Integer scale:** scale the emulated display to the largest integer scale factor to fit the host display. This provides the highest possible picture quality, at the cost of black bars if the host display's resolution is not divisible by the emulated display's resolution.
  * **4:3 integer scale:** stretch the emulated display to a 4:3 aspect ratio, then scale it to the largest integer scale factor to fit the host display.
  * **4:3 integer scale (vertical):** same as above, but only using an integer scale factor for the height, while the width is adjusted to maintain the 4:3 aspect ratio. All lines have the same height, which is ideal for shaders with a scanline effect.
  * **Center:** center the emulated display on the host display without further scaling.
  * **4:3 center:** stretch the emulated display to a 4:3 aspect ratio, then center it on the host display without further scaling.

* **Apply fullscreen stretch mode when maximized:** apply the picture mode selected above in windowed mode if *Resizable window* is enabled and the window is maximized. Not available on macOS hosts.
* **CGA composite settings:** adjust the picture's hue, saturation, brightness, contrast and sharpness. Only available when emulating a composite CGA monitor.
* **Window scale factor:** scale the emulated display to half (*0.5x*), normal (*1x*), 50% larger (*1.5x*), double (*2x*) or larger (up to *8x*) sizes.
* **HiDPI scaling:** automatically scale the emulated display to real size if your host system has a HiDPI display. This option can be used alongside *Window scale factor* above.

.. note:: If HiDPI scaling is disabled on a host with a HiDPI display, the emulated display's size may be off by one pixel due to an integer scaling limitation.

* **Filter method:** select the filtering method (*Nearest* or *Linear*) to be used when scaling the emulated display.
* **Renderer:** select a graphical renderer for the emulated display.

  * **Qt (Software)** is recommended in most cases.
  * **OpenGL** and **Vulkan** allow for shader effects to be applied to the emulated display, however, they are not compatible with older integrated GPUs.

* **Renderer options:** open a window to configure the *OpenGL* and *Vulkan* renderers. This option will be available if any of those renderers is selected.

  * **Synchronize with video:** update the emulated display at its current refresh rate.
  * **Use target framerate:** update the emulated display at the selected refresh rate.
  * **VSync:** enable vertical sync. Recommended if tearing artifacts are observed.
  * **GPU:** graphics processor to use for rendering. Only available on the *Vulkan* renderer.
  * **Add:** add a ``.glsl``/``.glslp`` (OpenGL) or ``.slangp`` (Vulkan) file to the list of shaders to apply on the emulated display.
  * **Remove:** remove the selected shader from the list.
  * **Configure:** open a window to configure parameters on the selected shader.
  * **Move up/down:** move the selected shader up or down in the processing order.

.. note::
  * Many shaders are available for simulating CRT displays, VHS tapes and other aesthetics; the RetroArch `glsl-shaders <https://github.com/libretro/glsl-shaders>`_ and `slang-shaders <https://github.com/libretro/slang-shaders>`_ repositories are good places to start.
  * ``.cg`` and ``.cgp`` shaders are not supported, as these formats are long deprecated.

* **OpenGL input stretch mode:** select the picture mode to use for the raw image data fed into the applied OpenGL shader(s). Refer to *Fullscreen stretch mode* below for the available options.
* **OpenGL input scale:** scale the raw image data fed into the applied OpenGL shader(s) to half (*0.5x*), normal (*1x*), 50% larger (*1.5x*), double (*2x*) or larger (up to *8x*) sizes.

Media
-----

This menu lists all storage drives, USB devices and ports, and network cards attached to the emulated machine, and provides the same options that are accessible by clicking the respective device's icon on the :doc:`status bar <statusbar>`.

The **Clear image history** option empties the list of recently-loaded images on all storage drives.

Tools
-----

  .. _settings:

* **Settings:** open the :doc:`Settings <../settings/index>` window to configure the emulated machine.
* **Update status bar icons:** enable the activity lights on :doc:`status bar <statusbar>` icons. Unchecking this option may improve emulation performance on low-end host systems.
* **Show USB activity:** enable the activity lights on the :ref:`USB ports icon <usage/statusbar:|usb_port| USB ports>`, as some USB devices are constantly active, which can be distracting.

  .. _take-screenshot:

* **Take screenshot:** take a screenshot of the emulated display and save it as a .png image in the ``screenshots`` subdirectory found in the emulated machine's directory, which can be opened with the **Open screenshots folder** option below. You can alternatively press :kbd:`Ctrl`\ +\ :kbd:`F11` (:ref:`customizable <usage/preferences:|key_bindings| Key bindings>`) to take a screenshot.

  .. _take-raw-screenshot:

* **Take raw screenshot:** same as *Take screenshot* above, but making a pixel-perfect capture of the machine's video output instead, without any processing such as scaling and shaders.

  .. _copy-screenshot:

* **Copy screenshot:** take a screenshot of the emulated display and copy it to the host system's clipboard.

  .. _copy-raw-screenshot:

* **Copy raw screenshot:** same as *Copy screenshot* above, but making a pixel-perfect capture of the machine's video output instead, without any processing such as scaling and shaders.
* **Sound:** provides the same options that are accessible by clicking the :ref:`sound icon on the status bar <usage/statusbar:|sound| Sound>`.
* **Preferences:** open the :doc:`Preferences window <preferences>` window to configure options related to 86Box as a whole.
* **Expansion bus devices:** open the *Expansion bus devices* window, which lists all PCI, MCA and EISA devices installed on the emulated machine and their identification data. Only available on machines with any of these buses.

  * On Micro Channel Architecture (MCA) and EISA devices, the required `Adapter Definition File <https://ardent-tool.com/adapters/ADF.html>`_ or EISA configuration file for each device is also listed. Select a device and press *Download file* to open a web page where the file can be downloaded.

* **Memory viewer:** open the :ref:`usage/menubar:Memory viewer` window.
* **Software keyboard:** open the :ref:`usage/menubar:Software keyboard` window.
* **Open printer tray:** open the host system's file browser on the directory where documents printed by :ref:`emulated printers <settings/ports:LPT1-4>` are saved.
* **Open screenshots folder:** open the host system's file browser on the directory where screenshots of this emulated machine are saved. Screenshots can also be viewed through the :doc:`manager`.

.. note:: Discord integration has been moved to the :doc:`VM manager <manager>` and its :ref:`preferences <usage/preferences:Discord>`.

Memory viewer
^^^^^^^^^^^^^

The memory viewer allows for inspecting and debugging the software running on the emulated machine. It provides:

* A **hexadecimal view** of physical or linear memory, with options for editing, filling, searching and dumping memory to a file.
* A **register view** displaying the current state of the processor.
* A **disassembly view**, where a breakpoint can be set or cleared by double-clicking a line.
* Controls for pausing, resuming and stepping through processor instructions.
* A **debugger command line**, which can be shown or hidden with :kbd:`Ctrl`\ +\ :kbd:`D`. Enter ``help`` for a list of commands. See `Qt debugger commands <https://github.com/86Box/86Box/blob/master/doc/debugger-commands.md>`_ on the 86Box source code for more information.

.. note:: The :ref:`dynamic recompiler <settings/machine:Dynamic Recompiler>` is temporarily disabled while the memory viewer is open.

Software keyboard
^^^^^^^^^^^^^^^^^

The software keyboard displays the emulated machine's keyboard on screen, allowing for any keys to be pressed with the host mouse, including special keys which may not be present on the host keyboard. Keys being held down on the host keyboard and the state of the keyboard's indicator lights are also displayed.

* **Click** on a key to press it, or hold down the mouse button to hold the key down.
* **Click** on a modifier key such as :kbd:`Ctrl` or :kbd:`Alt` to hold it down until another key is pressed. For example, clicking :kbd:`Ctrl`, :kbd:`Alt` and :kbd:`Del` in sequence sends the :kbd:`Ctrl`\ +\ :kbd:`Alt`\ +\ :kbd:`Del` combination.
* **Double-click** on a modifier key or **middle-click** on any key to keep it held down. Click on the key again to release it, or click *Release All* to release all keys.
* **Right-click** for additional options, including *Always on top*, which keeps the software keyboard above other windows.

The *Layout* box selects the keyboard layout to display. *Auto (match machine)* displays the layout corresponding to the :ref:`emulated keyboard <settings/input:Keyboard>`.

Help
----

* **Documentation:** open the very documentation you're reading.
* **About 86Box:** show credits, license and build information about 86Box.
