|display| Display
=================

The **Display** page contains settings related to the emulated machine's 2D and 3D video cards.

|general_display| General
-------------------------

Video
^^^^^

Video card to emulate. This box only lists cards supported by the machine's expansion buses. Click |clear| to search for cards by name, bus or model variant. On machines equipped with an on-board video chip, the *Internal device* option enables the on-board video.

The *Configure* button opens a new window with settings specific to the selected video card, such as the amount of video memory.

Video #2-#4
^^^^^^^^^^^

Optional additional video cards to emulate, for multi-monitor configurations. Click |clear| to search for cards by name or bus. Each additional card's video output is displayed on a separate window; see the :ref:`View menu <usage/menubar:View>` for options related to these windows.

These boxes only list cards which can be installed alongside the ones already selected, according to the same rules which apply to real hardware:

* **PCI** and **AGP** cards which support multi-monitor operation can be combined with other PCI or AGP cards. Only a single AGP card can be installed.
* One monochrome card, such as the **MDA**, **Hercules** or **Hercules Plus**, can be added alongside any color card.
* **CGA**, **EGA** and **(S)VGA** cards on the ISA bus cannot be combined with each other or with PCI and AGP cards, as they share resources. An IBM EGA can still be added as an additional card to an MDA or CGA system.

As with the primary card above, the *Configure* buttons can be used to configure the selected cards.

Voodoo 1 or 2 Graphics
^^^^^^^^^^^^^^^^^^^^^^

Emulate a **3dfx Voodoo** add-on 3D accelerator, connected to both the PCI bus and the video card selected above.

.. note::
  * This option and the other accelerator options below are enabled only if they're supported by the emulated machine and the video cards selected above.
  * The **Voodoo Banshee** and **Voodoo 3** are independent video cards, which are not found here; they must be selected on one of the :ref:`video card <settings/display:Video>` boxes above, and this Voodoo Graphics option **cannot be selected** alongside them. For these cards, the *Configure* button next to the :ref:`settings/display:Video` box provides similar settings to the ones listed below.

The *Configure* button opens a new window with settings specific to the accelerator card:

* **Voodoo type:** type of Voodoo card to emulate.

  * **Voodoo Graphics:** the original Voodoo model, with a single Texture Mapping Unit operating at 50 MHz.
  * **Obsidian SB50 + Amethyst:** a variant of the Voodoo Graphics, with two Texture Mapping Units operating at 50 MHz.
  * **Voodoo 2:** the second Voodoo model, with two Texture Mapping Units operating at 90 MHz, as well as SLI support.

* **Framebuffer memory size** / **Texture memory size**: amount of video memory for the Frame Buffer Interface and Texture Mapping Unit(s), respectively.
* **Bilinear filtering:** apply bilinear filtering to smooth out textures displayed on screen.
* **Dither subtraction:** apply a different texture dithering algorithm.
* **Screen Filter:** apply a filter to make the screen picture resemble the DAC (digital-to-analog converter) output of a real Voodoo card.
* **Render threads:** split the workloads of each Voodoo card into different CPU threads for faster emulation. The recommended maximum amount of render threads depends on your host system's CPU core count, and whether or not Voodoo 2 SLI is enabled:

+----------+----------------------------------+
|Host cores|Recommended maximum render threads|
|          +-----------------+----------------+
|          |Single card      |Voodoo 2 SLI    |
+==========+=================+================+
|2         |1                |1               |
+----------+-----------------+----------------+
|4         |2                |1               |
+----------+-----------------+----------------+
|6 or 8    |4                |2               |
+----------+-----------------+----------------+
|10 or more|4                |4               |
+----------+-----------------+----------------+

* **SLI:** add a second Voodoo 2 card to the system, connected to the first one through a Scan Line Interleave (SLI) interface.
* **Dynamic Recompiler:** enable the Voodoo recompiler for faster emulation.

IBM 8514/A / XGA / PS/55 Display Adapter Graphics
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Emulate an **IBM 8514/A**, **XGA** or **PS/55 Display Adapter** add-on graphics accelerator. The 8514/A is available for both MCA and ISA buses (emulating a generic clone card on the latter), while the other two are available for the MCA bus only.

The *Configure* buttons next to each card open a new window with settings specific to that card, such as the amount of video memory for the 8514/A and model type for the XGA.

.. note:: Pairing the 8514/A and XGA with each other or with video cards from **ATI** or **S3** may result in compatibility issues, as each card implements a set of 8514/A features.

PC-98 Window Accelerator Board
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Emulate a graphics accelerator board for the **NEC PC-98** series, connected to the C-BUS or the PC-9821 local bus. Only available on PC-98 machines.

The *Configure* button opens a new window for selecting the board model and changing its settings. NEC, MELCO and I-O DATA boards based on Cirrus Logic, S3 and Matrox chips are available.

PowerVR PCX1/PCX2 Graphics
^^^^^^^^^^^^^^^^^^^^^^^^^^

Emulate an **NEC PowerVR PCX1** or **PCX2** add-on 3D accelerator connected to the PCI bus.

The *Configure* button opens a new window with settings specific to the accelerator card, such as the chip type.

|monitor| Monitor
-----------------

All settings in this tab, except for :ref:`Monitor EDID <settings/display:Monitor EDID>`, can be changed without a hard reset of the emulated machine.

VGA screen type
^^^^^^^^^^^^^^^

Select the VGA monitor type to emulate. Color, grayscale, amber, green and white phosphor monitors are available.

Grayscale conversion type
^^^^^^^^^^^^^^^^^^^^^^^^^

Select the color-to-grayscale conversion profile to use when a grayscale monitor is selected. BT.601, BT.709 and Average profiles are available.

Monitor EDID
^^^^^^^^^^^^

Customize the emulated monitor's `Extended Display Identification Data <https://en.wikipedia.org/wiki/Extended_Display_Identification_Data>`_, which reports a model name, supported resolutions and other information to `DDC2 <https://en.wikipedia.org/wiki/Display_Data_Channel>`_\ -compatible video cards.

The *Custom...* box allows for loading a custom EDID, which must be a binary file up to 256 bytes in size, or a plain text file containing an ``edid-decode`` report including the ``edid-decode (hex):`` section. The *Export...* button saves the default 86Box EDID to a binary file for customization.

Overscan
^^^^^^^^

Add an overscan border around the display. Most video hardware types support this option.

Inverted VGA monitor
^^^^^^^^^^^^^^^^^^^^

Emulate a VGA monitor with inverted colors. Only applicable when emulating VGA-compatible video hardware.

Change contrast for monochrome display
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Optimize the contrast of monochrome CGA monitors for 4-color operation. Only applicable when emulating CGA-compatible video hardware with a monochrome monitor selected through the *Configure* button next to the :ref:`settings/display:Video` box.

Disable pixel and line doubling
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Display low resolution video modes at their original size, without the doubling of pixels and lines performed by EGA, VGA and compatible hardware. A 320x200 mode, which such hardware outputs at 640x400, is displayed at 320x200. This is useful for taking original size :ref:`raw screenshots <usage/menubar:Tools>` and for shaders which perform their own scaling.

|video_input| Video input
-------------------------

This tab is only displayed on machines with PCI slots, or if a video card with capture capabilities is selected.

Video capture card
^^^^^^^^^^^^^^^^^^

Emulate a **Brooktree Bt848**, **Bt848A**, **Bt849A** or **Conexant Fusion 878A** video capture and TV tuner card connected to the PCI bus. Click |clear| to search for cards by name.

The *Configure* button opens a new window with settings specific to the capture card, such as FM radio support.

Video input
^^^^^^^^^^^

Select what is connected to the video input of an emulated capture card, or of a video card with capture capabilities. These settings are only displayed if any such card is selected, and can be changed without a hard reset of the emulated machine. The following video cards can be used:

* **3dfx Voodoo3 3500 TV**.
* **S3 ViRGE** series cards. On most models, a *Video input digitizer* with a TV tuner can be selected through the card's :ref:`Configure button <settings/display:Video>`.
* **ATI All-In-Wonder 128**.
* **Cirrus Logic GD5446** and **GD5480**, if *Video capture* is enabled through the card's *Configure* button.

The following options are available:

* **Source:** video signal to provide:

  * **Off:** no signal.
  * **Test pattern:** standard color bars.
  * **Image:** still image file.
  * **Local video:** video file, played in a loop.
  * **Raw YUYV file:** uncompressed video file.
  * **Network stream:** live video from an HTTP, HTTPS or RTP *Stream URL*.

* **Field standard:** analog television standard of the video signal. Several variants of NTSC, PAL and SECAM are available. Match this with the region configured on the capture software. For mainland China channels, use **PAL-D/K** instead of **PAL-D**.
* **RF channel:** television channel through which TV tuners receive the video input, if no TV stations are configured below.
* **Aspect ratio:** how to fit widescreen content into the 4:3 video frame.
* **TV stations:** open a window for configuring up to 32 virtual stations for the emulated machine's TV tuners to receive. Each station has a channel, a name and a program, which can be a video file, network stream, still image, test pattern or the video input configured above.

.. note:: The **Local video** and **Network stream** sources require `FFmpeg <https://ffmpeg.org>`_ to be installed on the host system. Its location can be set on the :ref:`Preferences window <usage/preferences:FFmpeg executable>`. See :ref:`settings/sound:FM radio stations` for configuring FM radio reception.
