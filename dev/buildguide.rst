Build guide
===========

86Box is built using `CMake <https://cmake.org/>`_ in combination with other build systems. The build actions are described in ``CMakeLists.txt`` files in most directories, which are the translated to the build system of choice by a CMake generator.

The following files are of particular interest:

* ``./CMakeLists.txt`` is the top level file, which defines the 86Box project and available configuration options;
* ``./src/CMakeLists.txt`` defines the main 86Box executable target

.. note:: Earlier versions of 86Box included toolchain files in the ``cmake`` directory, which had to be passed in the ``CMAKE_TOOLCHAIN_FILE`` variable to build with the recommended compiler flags. These flags are now applied automatically, so the toolchain files are no longer required. They are deprecated and will be removed in a future release; attempting to use them produces a warning during project generation. If your CMake command line contains a ``-D CMAKE_TOOLCHAIN_FILE=./cmake/…`` or ``--toolchain`` option pointing to one of these files, simply remove it.

Presets
-------

The ``CMakePresets.json`` file contains several common compilation options for 86Box:

.. list-table::
    :header-rows: 1

    * - Build name
      - Debug
      - Dev. branch
      - Optimized
    * - ``regular`` 
      - ✖
      - ✖
      - ✖
    * - ``development`` 
      - ✖
      - ✔
      - ✖
    * - ``debug``
      - ✔
      - ✖
      - ✖
    * - ``dev_debug``
      - ✔
      - ✔
      - ✖
    * - ``ultra_debug``
      - ✔
      - ✔
      - ✖
    * - ``optimized``
      - ✖
      - ✖
      - ✔

The ``ultra_debug`` preset disables all compiler optimizations and includes extended debug information, which makes it easier to step through the code in a debugger at the cost of performance. The ``optimized`` preset enables link-time optimization and tunes the build for the CPU of the machine it is compiled on, so the resulting executable may not run on other machines.

The presets are consumed during the initial project generation stage by using the ``--preset`` CMake command line option, e.g.:

.. code-block:: bash

    $ cmake … --preset regular

.. note:: Presets require CMake 3.21 or newer.

Obtaining the source code
-------------------------

There are multiple ways to obtain the 86Box source code in order to build it:

* Use the ``git`` command line. The utility needs to be installed and present in the search path.

  .. code-block:: bash

        $ git clone https://github.com/86Box/86Box.git

* Use GitHub Desktop, SourceTree, Git for Windows or other Git frontend on your host.

* Download a ZIP file from GitHub and extract it. (not recommended)

Prerequisites
-------------

The build process requires the following tools:

* CMake (>= 3.16)
* ``pkg-config``
* libatomic

Development files for the following libraries are also needed:

* FluidSynth
* FreeType
* libarchive
* libpng
* libslirp
* libsndfile
* RtMidi
* SDL3
* zlib
* zstd
* OpenAL (by default) or FAudio (installing FAudio is optional on Windows)
* libserialport (optional, needed for external OPL2Board support)
* libvdeplug (optional, needed for VDE networking support)
* Vulkan headers (optional, needed for Vulkan renderer support)
* Qt 6 (optional, can be disabled)

.. note:: Qt 6 is used by default. Building with Qt 5 is still possible by passing ``-D USE_QT6=OFF`` when generating the project; in that case, install the Qt 5 equivalents of the Qt packages listed below.

Obtaining the dependencies
^^^^^^^^^^^^^^^^^^^^^^^^^^

MSYS2
"""""

.. code-block:: bash

    $ pacman -Syu $MINGW_PACKAGE_PREFIX-ninja $MINGW_PACKAGE_PREFIX-cmake \
                  $MINGW_PACKAGE_PREFIX-gcc $MINGW_PACKAGE_PREFIX-pkgconf \
                  $MINGW_PACKAGE_PREFIX-openal $MINGW_PACKAGE_PREFIX-freetype \
                  $MINGW_PACKAGE_PREFIX-sdl3 $MINGW_PACKAGE_PREFIX-zlib \
                  $MINGW_PACKAGE_PREFIX-zstd $MINGW_PACKAGE_PREFIX-libpng \
                  $MINGW_PACKAGE_PREFIX-rtmidi $MINGW_PACKAGE_PREFIX-fluidsynth \
                  $MINGW_PACKAGE_PREFIX-libslirp $MINGW_PACKAGE_PREFIX-libsndfile \
                  $MINGW_PACKAGE_PREFIX-libarchive $MINGW_PACKAGE_PREFIX-libserialport \
                  $MINGW_PACKAGE_PREFIX-qt6-static \
                  $MINGW_PACKAGE_PREFIX-qt6-translations \
                  $MINGW_PACKAGE_PREFIX-libwebp $MINGW_PACKAGE_PREFIX-libtiff \
                  $MINGW_PACKAGE_PREFIX-vulkan-headers


.. note:: The command installs the packages only for the currently used MinGW environment, therefore you will need to repeat the procedure for every target you plan to build for.

Ubuntu, Debian
""""""""""""""

.. code-block:: bash

    $ sudo apt install build-essential cmake \
                       pkg-config ninja-build libfreetype-dev libsdl3-dev \
                       libzstd-dev libpng-dev libopenal-dev librtmidi-dev \
                       libfluidsynth-dev libsndfile1-dev libserialport-dev \
                       qt6-base-dev qt6-base-private-dev qt6-tools-dev \
                       qt6-tools-dev-tools qt6-l10n-tools qt6-translations-l10n \
                       libevdev-dev libxkbcommon-dev \
                       libxkbcommon-x11-dev libslirp-dev libarchive-dev \
                       libvdeplug-dev libvulkan-dev


Arch
""""

.. code-block:: bash
  
    $ sudo pacman -Sy base-devel cmake pkgconf ninja \
                      freetype2 sdl3 zstd libpng openal rtmidi libslirp \
                      fluidsynth libsndfile libserialport qt6-base \
                      qt6-tools libevdev libxkbcommon \
                      libxkbcommon-x11 vulkan-devel libarchive


Fedora
""""""

* Fedora 41 and newer (DNF5)

  .. code-block:: bash

        $ sudo dnf group install c-development
        $ sudo dnf install cmake pkg-config ninja-build \
                           freetype-devel SDL3-devel libatomic libzstd-devel \
                           libpng-devel libslirp-devel libXi-devel \
                           openal-soft-devel rtmidi-devel fluidsynth-devel \
                           libsndfile-devel libserialport-devel qt6-linguist \
                           qt6-qtbase-devel qt6-qtbase-private-devel \
                           qt6-qttools-devel wayland-devel libevdev-devel \
                           libxkbcommon-x11-devel zlib-ng-compat-static \
                           libpng-static libarchive-devel



macOS (Homebrew)
""""""""""""""""

.. code-block:: bash

    $ brew install cmake ninja pkg-config freetype sdl3 zstd libpng \
                   openal-soft rtmidi libslirp fluid-synth libsndfile \
                   libserialport libarchive vde vulkan-headers qt

.. note:: Some of these packages (OpenAL Soft and libarchive) are keg-only, meaning Homebrew does not link them into its default prefix. Point CMake to them by appending the following options when generating the project:

   .. code-block:: bash

        -D OpenAL_ROOT=$(brew --prefix openal-soft) \
        -D LibArchive_ROOT=$(brew --prefix libarchive)


FreeBSD
"""""""

.. code-block:: bash

    $ pkg install cmake pkgconf freetype-gl sdl3 zstd libspng openal-soft \
                  rtmidi qt6-base qt6-tools libslirp fluidsynth libsndfile \
                  libarchive

.. note:: If you get an error about ``linux/input.h`` while building, this is due to ``libevdev.h`` mistakenly importing a Linux header file on FreeBSD. Copy the full path of ``libevdev.h`` from the error and open it with an editor. Within the file, replace the ``linux/input.h`` reference with ``dev/evdev/input.h`` and try building again.

Building
--------

Building 86Box can generally be condensed to the following steps:

1. Generate the project. This generally involves invoking the following base command line with additional options according to the development environment:

   .. code-block:: bash

        $ cmake -B <build directory> -S <source directory>


   Build directory is where the resulting binaries and other build artifacts will be stored. Source directory is the location of the 86Box source code.

   Presets are specified at this point by using the ``--preset`` option.

   Other options can be specified using the ``-D`` option, e.g. ``-D NEW_DYNAREC=ON`` enables the new dynamic recompiler. See ``CMakeLists.txt`` in the root of the repository for the full list of available options.

2. Build the project itself. This can be done by changing to the chosen build directory and invoking the chosen build system, or you can use the following universal CMake command:

   .. code-block:: bash

        $ cmake --build <build directory>

   Appending the ``-jN`` option (where ``N`` is a number of threads you want to use for the compilation process) will run the build on multiple threads, speeding up the process some.

   .. note:: If you make changes to the CMake build files, running the command will automatically regenerate the project. There is no need to repeat step 1 or to delete the build directory.

3. If everything succeeds, you should find the resulting executable in the build directory. Depending on the build system, it might be located in some of its subdirectories.

.. tip:: The executable can be copied to a consistent location by running the following command:

   .. code-block:: bash

        $ cmake --install <build directory> --prefix <destination>

   The emulator file should then be copied into a ``bin`` directory in the specified location.

   Appending the ``--strip`` parameter will also strip debug symbols from the executable in the process.
