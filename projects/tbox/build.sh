#!/bin/bash -eu
# tbox ships a POSIX-sh ./configure (xmake.sh) that generates a Makefile.
./configure --toolchain=clang --kind=static --mode=release \
  --demo=n --small=n --xml=y --object=y --charset=y --zip=n --hash=n \
  --regex=n --database=n --coroutine=n --info=n
make -j$(nproc)
LIB=$(find build -name 'libtbox.a' | head -n1)
INC=$(dirname "$(find build -name tbox.config.h | head -n1)")
$CC $CFLAGS -I src -I "$INC" -c $SRC/tbox_fuzzer.c -o fuzzer.o
$CC $CFLAGS $LIB_FUZZING_ENGINE fuzzer.o "$LIB" -lm -lpthread -o $OUT/tbox_fuzzer
