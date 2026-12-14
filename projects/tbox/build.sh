#!/bin/bash -eu
# Copyright 2026 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
################################################################################

# tbox ships a POSIX-sh ./configure (xmake.sh) that generates a Makefile.
./configure --toolchain=clang --kind=static --mode=release \
  --demo=n --small=n --xml=y --object=y --charset=y --zip=n --hash=n \
  --regex=n --database=n --coroutine=n --info=n
make -j$(nproc)
LIB=$(find build -name 'libtbox.a' | head -n1)
INC=$(dirname "$(find build -name tbox.config.h | head -n1)")
$CC $CFLAGS -I src -I "$INC" -c $SRC/tbox_fuzzer.c -o fuzzer.o
$CC $CFLAGS $LIB_FUZZING_ENGINE fuzzer.o "$LIB" -lm -lpthread -o $OUT/tbox_fuzzer
