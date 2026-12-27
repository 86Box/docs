|input_devices| Input devices
=============================

The **Input devices** page contains settings related to the emulated machine's mouse, joysticks and other input devices.

.. note:: The **key bindings** previously available here are now in the :ref:`Preferences window <usage/preferences:|key_bindings| Key bindings>`.

Keyboard
--------

Select the keyboard type to emulate. This box only lists keyboards supported by the machine. Click |clear| to search for keyboards by name.

The *Configure* button opens a new window with settings specific to the selected keyboard type, such as the number of keys.

.. note:: Keys which are not present on the host system's keyboard can be pressed through the :ref:`software keyboard <usage/menubar:Software keyboard>`.

Key repeat
----------

Select how keys repeat while they're held down:

* **Emulated keyboard:** repeat keys at the rate set by the emulated operating system, like a real keyboard would. The repeat rate follows the emulation speed.
* **Host:** repeat keys at the rate set by the host operating system, as in previous 86Box versions.

This setting can be changed without a hard reset of the emulated machine.

Mouse
-----

Emulate a mouse. Click |clear| to search for mice by name. The following types are supported:

* **Bus mouse:** ISA expansion card with a mouse interface. The I/O port and IRQ used by the card are configurable.
* **Serial mouse:** connected to the serial port of your choosing.
* **PS/2 mouse:** connected to the PS/2 port. Only available on machines with a PS/2 mouse port.
* **USB mouse:** connected to a :ref:`USB port <settings/ports:|ports| USB>`.

The *Configure* button opens a new window with settings specific to the selected mouse type, such as the number of buttons, or the serial port for a serial mouse.

.. note::
  * **Serial mice** require the configured serial port to be :ref:`enabled <settings/ports:COM1-4>` and not in use by a :ref:`tablet <settings/input:Tablet>` or :ref:`other serial device <settings/ports:COM1-4>`.
  * The **middle mouse button** releases mouse capture when emulating a mouse with 2 buttons, and any of the **side buttons** releases it when emulating one with 3 or 4 buttons. On a mouse with 5 or more buttons, only the :ref:`keyboard shortcut <usage/preferences:|key_bindings| Key bindings>` can be used, as all buttons are passed through to the emulated machine.

Tablet
------

Emulate a tablet, touchscreen or light pen device, providing absolute (seamless) input on supported operating systems and/or applications. Click |clear| to search for devices by name.

The *Configure* button opens a new window with settings specific to the selected device type, such as the serial port for a serial tablet.

.. note::
  * **Serial tablets** require the configured serial port to be :ref:`enabled <settings/ports:COM1-4>` and not in use by a :ref:`mouse <settings/input:Mouse>` or :ref:`other serial device <settings/ports:COM1-4>`.
  * Use the :ref:`Action menu <usage/menubar:Action>`'s **Input device** option to switch to a crosshair cursor, or to switch between mouse and tablet when emulating both simultaneously.

Joystick
--------

Emulate one or more game controller(s), connected to the game port or :ref:`USB <settings/ports:|ports| USB>`. Click |clear| to search for controllers by name. The following types are supported:

* Generic **joysticks**, **gamepads**, **flight yokes** and a **steering wheel**, all with a variable number of buttons and analog axes (two axes make one analog stick).
* **CH Products** flight controllers such as the **Flightstick Pro** and **Virtual Pilot Pro**, optionally combined with **CH Pedals**.
* **Microsoft SideWinder Pad:** up to four gamepads, each with 10 buttons and a directional pad. Not compatible with standard game port joysticks; requires a driver in the emulated operating system.
* **Thrustmaster Flight Control System:** flight controller with four buttons, two or three axes and a POV hat.
* **Digital** game port controllers from **Creative**, **Gravis** and **Logitech**. Not compatible with standard game port joysticks; most require a driver in the emulated operating system.
* **USB** gamepads, joysticks and a driving wheel, both generic and from specific manufacturers. Up to four controllers of the same type are supported. Requires a machine with USB support or a :ref:`USB controller card <settings/ports:Card>`.

.. note:: A **generic game port card** is emulated if the machine has no game ports (either built-in or as part of a sound card) to accomodate the selected controller. This generic card uses the default I/O ports 200-207h, configurable through ISA Plug and Play on supported machines. On IBM PCjr and PS/1 machines, the card uses port 201h only.

Joystick 1-4...
---------------

Configure the mappings for each emulated controller. The *Device* box lists all game controllers connected to the host, while the other boxes allow you to map each axis, button or hat of the emulated controller to the host controller.

* Select *None* to leave an axis, button or hat unmapped.
* **Buttons** can also be mapped to the host controller's triggers, which must be pulled most of the way to press the emulated button.
* **Axes** can also be mapped to *Triggers (combined)*, which merges both triggers into a single axis centered at rest, as expected by some driving games. This option is only listed if the triggers can be identified on the host controller.

If you're not sure as to what axis or button numbers map to which sticks and buttons on the host controller, use the *Test* feature of Windows' *Game Controllers* control panel (``joy.cpl``) or another controller testing utility for your platform.

.. note:: On Windows hosts, **XInput controllers** (such as Xbox gamepads) are now natively supported, with the left and right triggers acting as separate axes; use *Triggers (combined)* to restore the previous single axis. Controllers can also be connected and disconnected while the emulated machine is running.
