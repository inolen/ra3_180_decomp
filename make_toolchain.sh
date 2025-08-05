#!/usr/bin/env bash

HOST=i686-linux-gnu
TARGET=i486-linux-gnu

SRCDIR=$PWD/toolchain/source
OBJDIR=$PWD/toolchain/build
PATCHDIR=$PWD/toolchain/patches
TARBALLDIR=$PWD/toolchain/tarballs
LOGFILE=$PWD/toolchain/build.log

SYSROOT=$OBJDIR/sysroot
BUILDROOT=$OBJDIR/buildroot

HOST_FORCECROSSCOMPILE=${HOST/-/-forcecross_}

set -ex

rm -f $LOGFILE
exec > >(tee -a $LOGFILE) 2>&1

mkdir -p $SRCDIR $OBJDIR $TARBALLDIR

# --------------------------------------------------------------------------------------------------
# phase 1
# 
# build the old toolchain (minus libc) for the current host
# --------------------------------------------------------------------------------------------------

export CPP=i686-linux-gnu-cpp
export CC=i686-linux-gnu-gcc
export CFLAGS="-std=gnu89"

# don't copy file if not changed
export INSTALL="/usr/bin/install -C"

# --------------------------------------------------------------------------------------------------
# binutils
# --------------------------------------------------------------------------------------------------

BINUTILS_VERSION=2.18
BINUTILS_SRCDIR=$SRCDIR/binutils-$BINUTILS_VERSION
BINUTILS_OBJDIR=$OBJDIR/binutils-$BINUTILS_VERSION-host
BINUTILS_TARBALL=$TARBALLDIR/binutils-$BINUTILS_VERSION.tar.bz2

mkdir -p $BINUTILS_SRCDIR $BINUTILS_OBJDIR

if ! [ -f $BINUTILS_TARBALL ]; then
  curl -o $BINUTILS_TARBALL https://ftp.gnu.org/gnu/binutils/binutils-$BINUTILS_VERSION.tar.bz2
fi

if ! [ -f $BINUTILS_SRCDIR/configure ]; then
  tar xf $BINUTILS_TARBALL -C $BINUTILS_SRCDIR --strip-components=1

  # fix a few issues with texinfo syntax changes
  sed -i -e 's/@subsubsection/@subsection/' $BINUTILS_SRCDIR/bfd/doc/elf.texi
  sed -i -e 's/@colophon/@@colophon/' $BINUTILS_SRCDIR/bfd/doc/bfd.texinfo
  sed -i -e 's/doc@cygnus.com/doc@@cygnus.com/' $BINUTILS_SRCDIR/bfd/doc/bfd.texinfo
fi

if ! [ -f $BINUTILS_OBJDIR/Makefile ]; then
  # --build / --host modify to go down the cross compiler code path
  cd $BINUTILS_OBJDIR && $BINUTILS_SRCDIR/configure CFLAGS="$CFLAGS -fcommon" \
                                                    --build=$HOST_FORCECROSSCOMPILE \
                                                    --host=$HOST_FORCECROSSCOMPILE \
                                                    --target=$HOST \
                                                    --prefix=/usr \
                                                    --disable-multilib \
                                                    --disable-nls \
                                                    --disable-werror \
                                                    --with-sysroot=yes
fi

make -C $BINUTILS_OBJDIR all
make -C $BINUTILS_OBJDIR install DESTDIR=$BUILDROOT

# --------------------------------------------------------------------------------------------------
# gmp
# --------------------------------------------------------------------------------------------------

GMP_VERSION=4.2.4
GMP_SRCDIR=$SRCDIR/gmp-$GMP_VERSION
GMP_OBJDIR=$OBJDIR/gmp-$GMP_VERSION-host
GMP_TARBALL=$TARBALLDIR/gmp-$GMP_VERSION.tar.gz

mkdir -p $GMP_SRCDIR $GMP_OBJDIR

if ! [ -f $GMP_TARBALL ]; then
  curl -o $GMP_TARBALL https://ftp.gnu.org/gnu/gmp/gmp-$GMP_VERSION.tar.gz
fi

if ! [ -f $GMP_SRCDIR/configure ]; then
  tar xf $GMP_TARBALL -C $GMP_SRCDIR --strip-components=1
fi

if ! [ -f $GMP_OBJDIR/Makefile ]; then
  cd $GMP_OBJDIR && $GMP_SRCDIR/configure --build=$HOST_FORCECROSSCOMPILE \
                                          --host=$HOST \
                                          --prefix=$BUILDROOT/usr/$HOST
fi

make -C $GMP_OBJDIR all
make -C $GMP_OBJDIR install

# --------------------------------------------------------------------------------------------------
# mpfr
# --------------------------------------------------------------------------------------------------

MPFR_VERSION=2.3.1
MPFR_SRCDIR=$SRCDIR/mpfr-$MPFR_VERSION
MPFR_OBJDIR=$OBJDIR/mpfr-$MPFR_VERSION-host
MPFR_TARBALL=$TARBALLDIR/mpfr-$MPFR_VERSION.tar.gz

mkdir -p $MPFR_SRCDIR $MPFR_OBJDIR

if ! [ -f $MPFR_TARBALL ]; then
  curl -o $MPFR_TARBALL https://www.mpfr.org/mpfr-$MPFR_VERSION/mpfr-$MPFR_VERSION.tar.gz
fi

if ! [ -f $MPFR_SRCDIR/configure ]; then
  tar xf $MPFR_TARBALL -C $MPFR_SRCDIR --strip-components=1
fi

if ! [ -f $MPFR_OBJDIR/Makefile ]; then
  cd $MPFR_OBJDIR && $MPFR_SRCDIR/configure --build=$HOST_FORCECROSSCOMPILE \
                                            --host=$HOST \
                                            --prefix=$BUILDROOT/usr/$HOST \
                                            --with-gmp=$BUILDROOT/usr/$HOST
fi

make -C $MPFR_OBJDIR all
make -C $MPFR_OBJDIR install

# --------------------------------------------------------------------------------------------------
# gcc
# --------------------------------------------------------------------------------------------------

GCC_VERSION=4.2.4
GCC_SRCDIR=$SRCDIR/gcc-$GCC_VERSION
GCC_OBJDIR=$OBJDIR/gcc-$GCC_VERSION-host
GCC_PATCHDIR=$PATCHDIR/gcc-$GCC_VERSION
GCC_TARBALL=$TARBALLDIR/gcc-$GCC_VERSION.tar.gz

mkdir -p $GCC_SRCDIR $GCC_OBJDIR

# set these so the --print-prog-name feature works correctly
export AR=$BUILDROOT/usr/bin/$HOST-ar
export AS=$BUILDROOT/usr/bin/$HOST-as
export LD=$BUILDROOT/usr/bin/$HOST-ld
export NM=$BUILDROOT/usr/bin/$HOST-nm
export OBJCOPY=$BUILDROOT/usr/bin/$HOST-objcopy
export OBJDUMP=$BUILDROOT/usr/bin/$HOST-objdump
export RANLIB=$BUILDROOT/usr/bin/$HOST-ranlib
export STRIP=$BUILDROOT/usr/bin/$HOST-strip

if ! [ -f $GCC_TARBALL ]; then
  curl -o $GCC_TARBALL https://gcc.gnu.org/pub/gcc/releases/gcc-$GCC_VERSION/gcc-$GCC_VERSION.tar.gz
fi

if ! [ -f $GCC_SRCDIR/configure ]; then
  tar xf $GCC_TARBALL -C $GCC_SRCDIR --strip-components=1

  patch -p1 -d $GCC_SRCDIR < $GCC_PATCHDIR/gcc-4.2.3-libgcc2-no-limits.patch

  # disable documentation, it fails to build with a more modern texinfo
  sed -i -e 's/rest.encap doc/rest.encap/' $GCC_SRCDIR/gcc/Makefile.in
  sed -i -e 's/lang.all.cross doc/lang.all.cross/' $GCC_SRCDIR/gcc/Makefile.in
  sed -i -e 's/install-man install-info //' $GCC_SRCDIR/gcc/Makefile.in
  sed -i -e 's/install-man install-info //' $GCC_SRCDIR/gcc/Makefile.in
fi

if ! [ -f $GCC_OBJDIR/Makefile ]; then
  # --build / --host modify to go down the cross compiler code path
  # --without-headers / --with-newlib prevent using any system or libc headers
  # --with-as / --with-ld make the compiled gcc use these by default
  # --with-sysroot is used so glibc is resolved on the final binutils / gcc build
  cd $GCC_OBJDIR && $GCC_SRCDIR/configure --build=$HOST_FORCECROSSCOMPILE \
                                          --host=$HOST_FORCECROSSCOMPILE \
                                          --target=$HOST \
                                          --prefix=$BUILDROOT/usr \
                                          --disable-bootstrap \
                                          --disable-decimal-float \
                                          --disable-libatomic \
                                          --disable-libgomp \
                                          --disable-libmudflap \
                                          --disable-libssp \
                                          --disable-libstdcxx \
                                          --disable-libquadmath \
                                          --disable-nls \
                                          --disable-shared \
                                          --disable-threads \
                                          --enable-languages=c \
                                          --without-headers \
                                          --with-newlib \
                                          --with-gmp=$BUILDROOT/usr/$HOST \
                                          --with-mpfr=$BUILDROOT/usr/$HOST \
                                          --with-as=$AS \
                                          --with-ld=$LD \
                                          --with-sysroot=yes
fi

make -C $GCC_OBJDIR all
make -C $GCC_OBJDIR install

# --disable-shared means that the libgcc_eh.a file isn't built. glibc depends
# on this library as it uses -lgcc_eh within its build system. this dependency
# can be satisfied by creating a symlink to libgcc.a, since that file contains
# the objects normally contained in libgcc_eh.a
if ! [ -f $BUILDROOT/usr/lib/gcc/$HOST/$GCC_VERSION/libgcc_eh.a ]; then
  ln -s libgcc.a $BUILDROOT/usr/lib/gcc/$HOST/$GCC_VERSION/libgcc_eh.a
fi

# --------------------------------------------------------------------------------------------------
# phase 2
#
# build the old toolchain for the target
# --------------------------------------------------------------------------------------------------

export CPP=$BUILDROOT/usr/bin/i686-linux-gnu-cpp
export CC=$BUILDROOT/usr/bin/i686-linux-gnu-gcc

# don't copy file if not changed
export INSTALL="/usr/bin/install -C"

# --------------------------------------------------------------------------------------------------
# kernel headers
# --------------------------------------------------------------------------------------------------

KERNEL_VERSION=2.6.24
KERNEL_SRCDIR=$SRCDIR/linux-$KERNEL_VERSION
KERNEL_OBJDIR=$OBJDIR/linux-$KERNEL_VERSION
KERNEL_TARBALL=$TARBALLDIR/linux-$KERNEL_VERSION.tar.gz

mkdir -p $KERNEL_SRCDIR $KERNEL_OBJDIR

if ! [ -f $KERNEL_TARBALL ]; then
  curl -o $KERNEL_TARBALL https://www.kernel.org/pub/linux/kernel/v2.6/linux-$KERNEL_VERSION.tar.gz
fi

if ! [ -f $KERNEL_SRCDIR/Makefile ]; then
  tar xf $KERNEL_TARBALL -C $KERNEL_SRCDIR --strip-components=1
fi

cp -ru $KERNEL_SRCDIR/. $KERNEL_OBJDIR
make -C $KERNEL_OBJDIR include/linux/version.h

mkdir -p $SYSROOT/usr/include/asm-generic \
         $SYSROOT/usr/include/asm \
         $SYSROOT/usr/include/linux

cp -ru $KERNEL_OBJDIR/include/asm-generic/. $SYSROOT/usr/include/asm-generic/
cp -ru $KERNEL_OBJDIR/include/asm-x86/. $SYSROOT/usr/include/asm/
cp -ru $KERNEL_OBJDIR/include/linux/. $SYSROOT/usr/include/linux/

# --------------------------------------------------------------------------------------------------
# glibc
# --------------------------------------------------------------------------------------------------

GLIBC_VERSION=2.7

GLIBC_SRCDIR=$SRCDIR/glibc-$GLIBC_VERSION
GLIBC_OBJDIR=$OBJDIR/glibc-$GLIBC_VERSION
GLIBC_PATCHDIR=$PATCHDIR/glibc-$GLIBC_VERSION
GLIBC_TARBALL=$TARBALLDIR/glibc-$GLIBC_VERSION.tar.gz
GLIBC_CRYPT_TARBALL=$TARBALLDIR/glibc-crypt-$GLIBC_VERSION.tar.gz
GLIBC_LINUXTHREADS_TARBALL=$TARBALLDIR/glibc-linuxthreads-$GLIBC_VERSION.tar.gz

# -march=i486 required to work around undefined reference to __sync_bool_compare_and_swap_4
GLIBC_CFLAGS="-g -O2 -march=i486"

mkdir -p $GLIBC_SRCDIR $GLIBC_OBJDIR

if ! [ -f $GLIBC_TARBALL ]; then
  curl -o $GLIBC_TARBALL https://ftp.gnu.org/gnu/glibc/glibc-$GLIBC_VERSION.tar.gz 
fi

if ! [ -f $GLIBC_SRCDIR/configure ]; then
  tar xf $GLIBC_TARBALL -C $GLIBC_SRCDIR --strip-components=1

  chmod +rw $GLIBC_SRCDIR/configure

  patch -p1 -d $GLIBC_SRCDIR < $GLIBC_PATCHDIR/glibc-2.7-configure.patch
  patch -p1 -d $GLIBC_SRCDIR < $GLIBC_PATCHDIR/glibc-2.7-manual.patch
fi

if ! [ -f $GLIBC_OBJDIR/Makefile ]; then
  cd $GLIBC_OBJDIR && CFLAGS="$GLIBC_CFLAGS" $GLIBC_SRCDIR/configure --build=$HOST \
                                                                     --host=$HOST \
                                                                     --target=$TARGET \
                                                                     --prefix=/usr \
                                                                     --without-cvs \
                                                                     --without-gd \
                                                                     --with-headers=$SYSROOT/usr/include \
                                                                     libc_cv_forced_unwind=yes \
                                                                     libc_cv_c_cleanup=yes

fi

CFLAGS="$GLIBC_CFLAGS" make -C $GLIBC_OBJDIR all
make -C $GLIBC_OBJDIR install install_root=$SYSROOT

# the minimal toolchain wasn't built with a sysroot, modify compilation
# flags to bring in the kernel headers / glibc
export CPPFLAGS="$CPPFLAGS --sysroot=$SYSROOT -isystem $SYSROOT/usr/include"
export CFLAGS="$CFLAGS --sysroot=$SYSROOT -isystem $SYSROOT/usr/include"

# --------------------------------------------------------------------------------------------------
# binutils
# --------------------------------------------------------------------------------------------------

BINUTILS_OBJDIR=$OBJDIR/binutils-$BINUTILS_VERSION

mkdir -p $BINUTILS_SRCDIR $BINUTILS_OBJDIR

if ! [ -f $BINUTILS_OBJDIR/Makefile ]; then
  cd $BINUTILS_OBJDIR && $BINUTILS_SRCDIR/configure --build=$HOST \
                                                    --host=$HOST \
                                                    --target=$TARGET \
                                                    --prefix=/usr \
                                                    --disable-multilib \
                                                    --disable-nls \
                                                    --disable-werror \
                                                    --with-sysroot=$SYSROOT
fi

make -C $BINUTILS_OBJDIR all
make -C $BINUTILS_OBJDIR install DESTDIR=$SYSROOT

# --------------------------------------------------------------------------------------------------
# gcc
# --------------------------------------------------------------------------------------------------

GCC_OBJDIR=$OBJDIR/gcc-$GCC_VERSION

mkdir -p $GCC_OBJDIR

# pass information about the target toolchain
export AR_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-ar
export AS_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-as
export LD_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-ld
export NM_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-nm
export OBJCOPY_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-objcopy
export OBJDUMP_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-objdump
export RANLIB_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-ranlib
export STRIP_FOR_TARGET=$SYSROOT/usr/bin/$TARGET-strip

export CPPFLAGS_FOR_TARGET=$CPPFLAGS
export CFLAGS_FOR_TARGET=$CFLAGS

if ! [ -f $GCC_OBJDIR/Makefile ]; then
  cd $GCC_OBJDIR && $GCC_SRCDIR/configure --build=$HOST \
                                          --host=$HOST \
                                          --target=$TARGET \
                                          --prefix=$SYSROOT/usr \
                                          --disable-multilib \
                                          --disable-nls \
                                          --enable-languages=c \
                                          --with-as=$AS_FOR_TARGET \
                                          --with-ld=$LD_FOR_TARGET \
                                          --with-sysroot=$SYSROOT 
fi

make -C $GCC_OBJDIR all
make -C $GCC_OBJDIR install
