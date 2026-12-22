|sound| Sound
=============

The **Sound** page contains settings related to the emulated machine's audio hardware.

Parallel port sound devices such as the **Disney Sound Source** and **Covox Speech Thing** are not present on this page; they can be configured through the :ref:`Ports page's Parallel ports tab <settings/ports:LPT1-4>`.

|general_sound| General
-----------------------

Sound card #1-#4
^^^^^^^^^^^^^^^^

Sound cards to emulate. Up to 4 different sound cards are supported. Only cards supported by the machine's expansion buses will be listed. Click |clear| to search for cards by name or bus. On machines equipped with an on-board sound chip, the *Internal device* option for sound card #1 enables the on-board sound.

The *Configure* button opens a new window with settings specific to the selected sound card, such as the I/O ports, IRQ and DMA channels for ISA cards.

Emulation for the Yamaha OPL series of synthesizers (used by many of the emulated cards) is provided by a modified `Nuked OPL2 Lite <https://github.com/nukeykt/Nuked-OPL2-Lite>`_, `Nuked OPL3 Fast <https://github.com/tgies/Nuked-OPL3-fast>`_ or `ymfm <https://github.com/aaronsgiles/ymfm>`_ library, per the :ref:`selection below <settings/sound:FM synth driver>`. Creative CQM emulation for select Sound Blaster cards is provided by the `Nuked CQM <https://github.com/nukeykt/Nuked-CQM>`_ library. ESFM emulation for ESS cards is provided by the `ESFMu <https://github.com/Kagamiin/ESFMu>`_ library. MOS Technology 6581 SID emulation for the Innovation SSI-2001 and The Entertainer is provided by a modified version of the `libresidfp <https://github.com/libsidplayfp/libresidfp>`_ library, maintained as part of 86Box. Philips SAA1099 emulation for the Creative Music System and compatible cards is provided by the `SAASound <https://github.com/stripwax/SAASound>`_ library, per the :ref:`selection below <settings/sound:C/MS synth driver>`. General Instrument AY-3-8913 emulation for the Mindscape Music Board is provided by the `Ayumi <http://sovietov.com/app/ayumi/ayumi.html>`_ library.

The **OPL2Board** requires an external hardware device containing an OPL2 chip. See :doc:`../hardware/externalopl` for more information.

FM synth driver
^^^^^^^^^^^^^^^

Emulation back-end to use for Yamaha OPL2 and OPL3 synthesizers. **Nuked** is the default, while **YMFM** may improve emulation performance at the cost of accuracy.

.. note:: **YMFM** is always used for OPL4 and OPM emulation on sound cards equipped with either of those synthesizers.

C/MS synth driver
^^^^^^^^^^^^^^^^^

Emulation back-end to use for the Philips SAA1099 chips on the Creative Music System / Game Blaster and compatible cards. **SAASound** is the default and more accurate option, while **Legacy** is the implementation from previous 86Box versions.

Enable audio input (mic/line-in)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Enable sound cards to record from a host audio input device such as a microphone or line input. This option and the ones below are only available if any of the selected sound cards supports recording.

Audio input device
^^^^^^^^^^^^^^^^^^

Host audio device to use for recording. The same device is connected to all sound cards which support recording.

Audio input sample rate
^^^^^^^^^^^^^^^^^^^^^^^

Audio sample rate target for recording. **44100 Hz** is recommended for most sound cards, as it divides evenly into the 44.1, 22.05 and 11.025 kHz rates commonly used by software.

.. note:: The **Audio output device** option previously available here is now in the :ref:`Preferences window <usage/preferences:|sound| Sound>`.

FM radio stations
^^^^^^^^^^^^^^^^^

Open a window for configuring virtual FM radio stations, which can be received by emulated TV and radio tuner cards such as the **3dfx Voodoo3 3500 TV** (NTSC) and some :ref:`video capture cards <settings/display:Video capture card>`. Each station has a frequency, a name and a program, which can be an audio or video file, network stream, test tone or the audio from the :ref:`video input <settings/display:Video input>`. The *Stereo* box determines whether the station is broadcast in stereo.

.. note:: Files and network streams require `FFmpeg <https://ffmpeg.org>`_ to be installed on the host system. Its location can be set on the :ref:`Preferences window <usage/preferences:FFmpeg executable>`.

|midi| MIDI
-----------

MIDI Out Device
^^^^^^^^^^^^^^^

Device to output MIDI music to, for sound cards equipped with an external MIDI output. Click |clear| to search for devices by name. The following devices are supported:

* **None:** don't output MIDI music.
* **FluidSynth:** a software soundfont synthesizer. Selecting a soundfont file is required; there will be no synthesizer output if no soundfont is configured.
* **Roland MT-32**/**CM-32L**/**CM-32LN Emulation:** emulate one of these Roland synthesizer modules. Emulation is provided by the `Munt <http://munt.sourceforge.net>`_ library. The module's ROMs are required and :ref:`must be installed separately <usage/roms:Roland MIDI ROMs>`.
* **Roland Sound Canvas (CLAP):** emulate a Roland SC-55 or SC-55mkII synthesizer module through the `Nuked SC-55 CLAP plugin <https://github.com/johnnovak/Nuked-SC55-CLAP>`_ used by DOSBox Staging, which :ref:`must be installed separately <usage/roms:Roland MIDI ROMs>`.
* **Roland synthesizers (88emu CLAP):** emulate one of many Roland synthesizer modules, including the MT-32, CM-32L, Sound Canvas and JV series, through the **88emu** headless CLAP plugin, which :ref:`must be installed separately <usage/roms:Roland MIDI ROMs>`. Use the *Configure* button to select the *Model* and the *ROM folder*.
* **OPL4-ML Daughterboard:** emulate a Yamaha OPL4-ML MIDI daughterboard.
* **System MIDI:** output to a MIDI device on the host system, such as the Windows software synthesizer or a USB MIDI adapter.

The *Configure* button opens a new window with settings specific to the selected output device, such as the soundfont to use for *FluidSynth* and the host MIDI device to use for *System MIDI*. All output devices can be attached, removed or configured without a hard reset of the emulated machine. The output device can also be changed through the :ref:`status bar <usage/statusbar:|sound| Sound>` or :ref:`Tools menu <usage/menubar:Tools>`.

.. note:: MIDI modules can also be connected directly to a serial port, without a MIDI-equipped sound card, by selecting the **RS-MIDI Sound Module** :ref:`serial device <settings/ports:COM1-4>`.

MIDI In Device
^^^^^^^^^^^^^^

Device to receive MIDI music from, for sound cards equipped with an external MIDI input. Click |clear| to search for devices by name. The following devices are supported:

* **None:** don't receive MIDI music.
* **System MIDI:** receive from a MIDI device on the host system, such as a USB MIDI adapter.

The *Configure* button opens a new window with settings specific to the selected input device, such as the host MIDI device to use for *System MIDI*. All input devices can be attached, removed or configured without a hard reset of the emulated machine.

Standalone MPU-401
^^^^^^^^^^^^^^^^^^

Emulate a standalone **Roland MIDI Processing Unit** ISA or PC-98 C-BUS card, which allows for MIDI input and output without a MPU-401-equipped sound card, and for running the few applications which require *intelligent mode* capability.

The I/O port and IRQ can be configured through the *Configure* button.
