#!/bin/sh

(cd opensbi && git apply ../patches/opensbi.patch)
(cd linux && git apply ../patches/linux.patch)
