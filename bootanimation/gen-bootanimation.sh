#!/bin/bash -e
#
# Copyright (C) 2016 The CyanogenMod Project
#               2017-2024 The LineageOS Project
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

PARAM_OUT=$1
PARAM_GENDIR=$2
PARAM_BOOTANIMATION_TAR=$3
PARAM_DESC_TXT=$4
PARAM_MOGRIFY=$5
PARAM_SOONG_ZIP=$6
PARAM_TARGET_SCREEN_HEIGHT=$7
PARAM_TARGET_SCREEN_WIDTH=$8
PARAM_TARGET_BOOTANIMATION_HALF_RES=$9

INTERMEDIATES=$PARAM_GENDIR/intermediates

mkdir -p $INTERMEDIATES

tar xfp $PARAM_BOOTANIMATION_TAR -C $INTERMEDIATES

# UnknownOS: full-screen animation (digital rain). Frames are stored at half of the
# screen resolution and BootAnimation scales each frame to the size in desc.txt, so
# TARGET_BOOTANIMATION_HALF_RES is always in effect. 30 fps.
if [ $PARAM_TARGET_SCREEN_HEIGHT -lt $PARAM_TARGET_SCREEN_WIDTH ]; then
    IMAGESCALEWIDTH=$PARAM_TARGET_SCREEN_HEIGHT
    IMAGESCALEHEIGHT=$PARAM_TARGET_SCREEN_WIDTH
else
    IMAGESCALEWIDTH=$PARAM_TARGET_SCREEN_WIDTH
    IMAGESCALEHEIGHT=$PARAM_TARGET_SCREEN_HEIGHT
fi

IMAGEWIDTH=$(expr $IMAGESCALEWIDTH / 2)
IMAGEHEIGHT=$(expr $IMAGESCALEHEIGHT / 2)
RESOLUTION="$IMAGEWIDTH"x"$IMAGEHEIGHT";

# fill the screen and crop the overflow, so other aspect ratios are not stretched
$PARAM_MOGRIFY -resize "$RESOLUTION^" -gravity center -extent $RESOLUTION -colors 256 $INTERMEDIATES/*/*.png;

echo "$IMAGESCALEWIDTH $IMAGESCALEHEIGHT 30" > $INTERMEDIATES/desc.txt;
cat $PARAM_DESC_TXT >> $INTERMEDIATES/desc.txt

$PARAM_SOONG_ZIP -L 0 -o $PARAM_OUT -C $INTERMEDIATES -D $INTERMEDIATES
