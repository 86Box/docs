Machines
========

Naming conventions
------------------

Each machine and each BIOS variant has two names: a **name** shown in the user interface, and an **internal name** used to identify it in configuration files. Display names can be corrected freely, while internal names are permanent, as described below.

Machine names
^^^^^^^^^^^^^

* Start with the **chipset** in square brackets, followed by the manufacturer and model. Machines without a chipset use the CPU or bus instead. Examples:

  * *[i440BX] Gigabyte GA-686BX*
  * *[8088] IBM PC (1981)*
  * *[MCA] IBM PS/2 model 50*

* Use the manufacturer's own model designation, including prefixes such as *GA-* or *MS-*.
* Add details in parentheses only when they are needed to distinguish between machines which would otherwise share a name, such as the year, planar type, board revision or CPU card. Examples: *IBM PC (1982)*, *IBM PS/2 model 70 (type 3)*, *DFI K6BV3+ (rev. A+)*, *ASUS P/I-P65UP5 (C-P6ND)*.
* OEM motherboards for which there is no evidence of a retail version being shipped should use the OEM machine's name.
* OEM motherboards with a retail version should use the retail name, with the OEM BIOS added as a BIOS variant of the retail machine. Example: Compaq's ProSignia/Deskpro 440BX BIOS is a variant of the *ECS P6BXT-A+*.
* If the machine has a device with configuration options, that device's name must match the machine's name without the chipset tag. Configuration files use it as the section heading for the machine's settings.

Machine internal names
^^^^^^^^^^^^^^^^^^^^^^

* Use lowercase letters and numbers only, without any dashes, underscores or other separation characters. The exceptions below are the only cases where underscores are allowed.
* Once a machine is included in a release, **never change its internal name**, as configuration files refer to the machine by it. If a machine has to be renamed, or is merged into another machine as a BIOS variant, add an entry to ``machine_migrations[]`` in ``src/config.c`` mapping the old internal name to the new machine and, if applicable, the BIOS variant that replaces it.
* Some manufacturers have established naming conventions to follow:

  * **FIC:** prefixed with ``fic``. Example: *VA-503A* -> ``ficva503a``
  * **Gigabyte:** omit the GA- prefix. Example: *GA-686BX* -> ``686bx``
  * **IBM:**

    * Generic IBM PC family clone BIOSes are filed as separate machines rather than BIOS variants. AT clones are prefixed with ``ibmat``. Example: *Quadtel AT clone* -> ``ibmatquadtel``
    * PS/1, PS/2 and PS/55 are prefixed with ``ibmps1``, ``ibmps2`` and ``ibmps55`` respectively, and allowed to use underscores to delimit the model. Example: *PS/2 model 30-286* -> ``ibmps2_m30_286``
    * PC Series machines are allowed to use an underscore between the model and the machine type. Example: *PC 140 (type 6260)* -> ``pc140_6260``

  * **Intel:**

    * Earlier models (Classic, Premiere, Advanced and Performance series) should use the board codename. Example: *Advanced/ATX* -> ``thor``
    * Later models (chipset + shortened codename) should use the model itself. Example: *CU430HX* -> ``cu430hx``

  * **MSI:** board code without the dash. Example: *MS-5156* (also called *TX4*) -> ``ms5156``

Some older machines predate these conventions. Their internal names are kept as they are, for the reason above.

BIOS variant names
^^^^^^^^^^^^^^^^^^

* Start with the **BIOS core** vendor and version, written the same way as on other machines with the same core, such as *AwardBIOS v4.51PG*, *AMIBIOS 6 (071595)* or *PhoenixBIOS 4.0 Release 6.0*. The `SoftHistory Wiki <https://wiki.softhistory.org>`_ provides useful information on identifying BIOS cores.
* If the machine manufacturer provides **their own** revision information for the BIOS (separate from the BIOS core), such as a version number, revision code or release date, it should be included in the name as well, separated by a dash.
* Machines whose BIOS was written by the machine manufacturer, rather than licensed from a BIOS vendor, start with the manufacturer's name instead. Example: *IBM BIOS - Revision 5700671 (10/19/81)*
* Add other details in parentheses after the revision, such as the OEM system the BIOS comes from, its language, a beta release, or a third-party BIOS upgrade vendor. Note modified images in square brackets.
* Examples:

  * *AwardBIOS v4.51PG - Revision F1*
  * *AMIBIOS 6 (071595) - Revision 2.0*
  * *PhoenixBIOS 4.0 Release 6.0 - Revision 05/20/97*
  * *MR BIOS V2.02*
  * *Award AST BIOS - Revision 2.02 (December 1995)*
  * *Intel AMIBIOS - Revision 1.00.03.DK08 (Toshiba Equium 5xx0D)*
  * *AMIBIOS 6 (071595) - Revision 1.10j (Japanese)*
  * *AwardBIOS v4.51PG - Revision 3.2 [Patched for larger drives]*

BIOS variant internal names
^^^^^^^^^^^^^^^^^^^^^^^^^^^

* Use the machine's internal name, followed by an underscore, then the vendor revision (as outlined above) also using lowercase letters and numbers only.
* If the vendor provides no revision information, use the BIOS vendor name instead. Only include the BIOS core version in case of a conflict.
* The BIOS variant's internal name is also the name of the machine's NVR file, and is stored in configuration files. Like machine internal names, it must be unique and **must not be changed** once released.
* The default BIOS variant's internal name should match the machine's internal name. However, when changing a machine's default BIOS variant, do not rename any variants, as the variant with the machine's internal name keeps it, so existing emulated machines carry on using the same Flash and NVR file, and the new default variant keeps its own internal name.
* A variant which replaced a separate machine keeps that machine's old internal name, which its ``machine_migrations[]`` entry points to.
* Examples:

  * Gigabyte GA-686BX *AwardBIOS v4.51PG - Revision F1* -> ``686bx_f1``
  * Jetway J-403TG *MR BIOS V2.02* -> ``403tg_mr``
  * Supermicro S2DGE *AMIBIOS 6 (063100) - Revision 1.6*, which became the default after *Revision 1.0* (``s2dge``) -> ``s2dge_rev16``
  * Intel CU430HX *Intel AMIBIOS - Revision 1.00.03.DK08 (Toshiba Equium 5xx0D)*, formerly a separate machine -> ``equium5200``
