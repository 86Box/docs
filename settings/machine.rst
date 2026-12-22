|machine| Machine
=================

The **Machine** page contains settings related to the emulated machine as a whole, such as the machine type, CPU type and amount of memory.

|machine_tab| Machine
---------------------

Machine type / Machine
^^^^^^^^^^^^^^^^^^^^^^

Machine/motherboard model to emulate. The *Machine* box lists all available models for the machine class selected on the *Machine type* box. Click |clear| to search for a machine by name or chipset across all classes.

The *Configure* button opens a new window with settings specific to the machine, such as BIOS type selection.

.. note:: Settings for the machine's on-board devices have been moved to the *Configure* buttons at the devices' respective locations; for instance, configuring the amount of installed video memory for an on-board video chip is now done through the *Configure* button next to the :ref:`Display page's Video box <settings/display:Video>` when the *Internal device* option is selected there.

Memory
^^^^^^

Amount of RAM to give the emulated machine. The minimum and maximum allowed amounts of RAM will vary depending on the machine selected above.

ECC
^^^

Install memory modules with error correction (ECC), as required by some BIOSes and tested by server and workstation software. Only available on machines with chipsets where ECC is emulated, which include the Intel 440BX, 440GX, and SMSC VictoryBX-66.

*Correctable error rate* enables reporting of simulated memory errors, at the specified average number of errors per hour. The contents of the memory are never changed. Set it to 0 to disable error simulation.

Synchronize with host clock
^^^^^^^^^^^^^^^^^^^^^^^^^^^

Automatically copy your host system's date and/or time over to the emulated machine's hardware real-time clock. Synchronization is performed every time the emulated operating system reads the hardware clock to calibrate its own internal clock, which usually happens once on every boot.

*Time zone* selects whether or not to use the host system's configured timezone for the machine's hardware clock, which depends on the emulated operating system: *Local* uses the timezone and is ideal for DOS and Windows, while *UTC* uses Coordinated Universal Time and is ideal for Linux.

*Date* selects how the clock's date is handled: *Match the host* uses the current year and date, *Offset the year by* uses the current date while adding or subtracting from the current year, *Always use the year* uses the current date in the specified year, and *Do not synchronize the date* disables date synchronization.

|processor| Processor
---------------------

CPU type / Frequency
^^^^^^^^^^^^^^^^^^^^

Main processor to emulate. The *Frequency* box lists all available speed grades for the processor family selected on the *CPU type* box. These boxes only list processor types and speed grades supported by the machine selected above.

Speed grades which were never officially sold are marked as *Underclocked*, *Overclocked* or *Engineering Sample*.

FPU
^^^

Math co-processor to emulate. This box is not available if the processor selected above has an integrated co-processor or lacks support for an external one.

Wait states
^^^^^^^^^^^

Number of memory wait states to use on a 286- or 386SX-class processor. This box is not available if any other processor family is selected above.

Weitek WTL 3167/4167 coprocessor
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Emulate a Weitek memory-mapped math co-processor, for the few professional applications which support it. The WTL 3167 is emulated on machines with a 386DX processor socket, and the WTL 4167 on machines with a 486 processor. It can be combined with the standard co-processor selected above.

|performance| Performance
-------------------------

PIT mode
^^^^^^^^

Emulation mode for the Programmable Interval Timer:

* **Auto:** choose the recommended mode for the emulated machine, which is **Fast** on 486-class and newer processors or **Accurate** on older ones. This covers most use cases.
* **Accurate:** advance the timer counters on every tick like the real chip. Slower, but required by a limited set of timing-sensitive applications.
* **Fast:** only update the timer counters on demand.

Dynamic recompiler
^^^^^^^^^^^^^^^^^^

Enable the dynamic recompiler, which provides faster but less accurate CPU emulation. The recompiler is available as an option for 486-class processors, and is mandatory starting with the Pentium.

.. note:: The recompiler can be disabled temporarily (even on processors where it is mandatory) through an option on the :ref:`Action menu <usage/menubar:Action>`, in the unlikely event that an application performs worse with the recompiler enabled. Selecting this temporary option again or restarting 86Box will reenable the recompiler.

Use the 486 interpreter for 286 and 386 processors
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Enable a faster but less accurate CPU emulation engine on 286- or 386-class processors. Recommended for low-end host systems which are struggling to emulate faster 386s. This option has no effect while the dynamic recompiler is enabled, and is not available if any other processor family is selected above.

Use the legacy 8088/8086/V20/V30 cores
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Emulate 8088, 8086, V20 and V30 processors with the engine from previous 86Box versions, instead of the new cycle-exact one. Faster but less accurate. Recommended for low-end host systems which are struggling to emulate these processors.

Accuracy
^^^^^^^^

These options are only required by software which depends on very specific hardware behavior. **Enabling them can greatly reduce performance.**

* **Exact 80-bit FPU arithmetic (SoftFloat):** enable a slower but more accurate math co-processor emulation, for running a limited set of operating systems and applications which demand full 80-bit precision from the floating point unit. Previously known as *Softfloat FPU*.
* **Track FPU instruction and data pointers:** keep the math co-processor's last instruction and operand pointers up to date while using the dynamic recompiler, for running a limited set of applications which demand access to that state. Can be combined with the option above for maximum FPU accuracy.
* **Debug registers on 486 and later processors:** enable the hardware breakpoint/watchpoint functionality on 486-class or newer processors, for running software debuggers and copy-protected games which require it. This functionality is always enabled on 386-class processors.
