FROM gcr.io/oss-fuzz-base/base-builder
RUN git clone --depth 1 https://github.com/tboox/tbox.git tbox
WORKDIR tbox
COPY build.sh tbox_fuzzer.c $SRC/
