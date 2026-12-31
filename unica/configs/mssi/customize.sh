# Copyright (c) 2025 Fede2782
# SPDX-License-Identifier: GPL-3.0-or-later

# MediaTek Compatibility Module (mssi)
# Adapted for Galaxy S26 Ultra (m3q / One UI 9 / SDK 37) base with Galaxy A34 5G (a34x / MT6877) donor.

if [[ "$TARGET_OS_SINGLE_SYSTEM_IMAGE" != "mssi" ]]; then
    LOG "\033[0;33m! Nothing to do\033[0m"
    return 0
fi

# [
# ADD_JAR_TO_CLASSPATH "<file>" "<classpath scope>" "<jar path>" "<min api>" "<max api>"
# Adds the given jar to the classpath and with the given scope and, optionally, sdk versions.
# If you specify max api you CANNOT omit min api but you can leave it blank/empty.
# Scope can be any value from: UNKNOWN, BOOTCLASSPATH, SYSTEMSERVERCLASSPATH, DEX2OATBOOTCLASSPATH, STANDALONE_SYSTEMSERVER_JARS
ADD_JAR_TO_CLASSPATH()
{
    _CHECK_NON_EMPTY_PARAM "FILE" "$1"
    _CHECK_NON_EMPTY_PARAM "SCOPE" "$2"
    _CHECK_NON_EMPTY_PARAM "JAR_PATH" "$3"

    local FILE="$1"
    local SCOPE="$2"
    local JAR_PATH="$3"
    local MIN_API="$4"
    local MAX_API="$5"
    local PROTO="$MODPATH/classpaths.proto"
    local CMD

    if [[ "$FILE" == "bootclasspath" ]]; then
        FILE="$WORK_DIR/system/system/etc/classpaths/bootclasspath.pb"
    elif [[ "$FILE" == "systemserverclasspath" ]]; then
        FILE="$WORK_DIR/system/system/etc/classpaths/systemserverclasspath.pb"
    fi

    if [ ! -f "$FILE" ]; then
        LOGW "Classpath file not found: ${FILE//$WORK_DIR/}"
        return 0
    fi

    local JAR_ON_DISK="$WORK_DIR$JAR_PATH"
    if [[ "$JAR_PATH" == "/system_ext/"* ]]; then
        JAR_ON_DISK="$WORK_DIR$JAR_PATH"
    elif [[ "$JAR_PATH" == "/system/"* ]]; then
        JAR_ON_DISK="$WORK_DIR/system$JAR_PATH"
    fi
    if [ ! -f "$JAR_ON_DISK" ]; then
        LOGW "Skipping classpath entry for missing jar: $JAR_PATH"
        return 0
    fi

    if [[ "$SCOPE" != "UNKNOWN" ]] && [[ "$SCOPE" != "BOOTCLASSPATH" ]] && [[ "$SCOPE" != "SYSTEMSERVERCLASSPATH" ]] && \
            [[ "$SCOPE" != "DEX2OATBOOTCLASSPATH" ]] && [[ "$SCOPE" != "STANDALONE_SYSTEMSERVER_JARS" ]]; then
        LOGE "\"$SCOPE\" is not a valid scope"
        return 1
    fi

    # Decode given binary file to text
    EVAL "cd \"$(dirname "$FILE")\"; protoc --decode=ExportedClasspathsJars --proto_path=\"$(dirname "$PROTO")\" \"$(basename "$PROTO")\" < \"$(basename "$FILE")\" > \"$(basename "$FILE").txt\""

    # Add to the text file
    {
        echo "jars {"
        echo "  path: \"$JAR_PATH\""
        echo "  classpath: $SCOPE"
        if [ "$MIN_API" ]; then
            echo "  min_sdk_version: \"$MIN_API\""
        fi
        if [ "$MAX_API" ]; then
            echo "  max_sdk_version: \"$MAX_API\""
        fi
        echo "}"
    } >> "$(dirname "$FILE")/$(basename "$FILE").txt"

    # Encode back text file to binary
    CMD="cd \"$(dirname "$FILE")\"; protoc --encode=ExportedClasspathsJars --proto_path=\"$(dirname "$PROTO")\" \"$(basename "$PROTO")\" < \"$(basename "$FILE").txt\" > \"$(basename "$FILE")\""
    EVAL "$CMD"
    EVAL "rm \"$(dirname "$FILE")/$(basename "$FILE").txt\""
}

# Soft copy helper (guards missing donor/source files so One UI 9 base differences are logged cleanly)
SAFE_ADD_TO_WORK_DIR()
{
    local SRC_SPEC="$1"
    local PART="$2"
    local ITEM="$3"
    local SRC_BASE SRC_FILE_PATH

    if [[ "$SRC_SPEC" == *"/"* ]]; then
        local M R
        M="$(cut -d "/" -f 1 -s <<< "$SRC_SPEC")"
        R="$(cut -d "/" -f 2 -s <<< "$SRC_SPEC")"
        SRC_BASE="$FW_DIR/${M}_${R}"
    else
        SRC_BASE="$SRC_DIR/prebuilts/samsung/$SRC_SPEC"
    fi

    while [[ "${ITEM:0:1}" == "/" ]]; do
        ITEM="${ITEM:1}"
    done

    if [[ "$PART" == "system_ext" ]]; then
        if [ -d "$SRC_BASE/system_ext" ]; then
            SRC_FILE_PATH="$SRC_BASE/system_ext/$ITEM"
        elif [ -d "$SRC_BASE/system/system/system_ext" ]; then
            SRC_FILE_PATH="$SRC_BASE/system/system/system_ext/$ITEM"
        else
            SRC_FILE_PATH="$SRC_BASE/system/system_ext/$ITEM"
        fi
    elif [[ "$PART" == "system" ]]; then
        if [ -d "$SRC_BASE/system/system" ]; then
            SRC_FILE_PATH="$SRC_BASE/system/$ITEM"
        else
            SRC_FILE_PATH="$SRC_BASE/system/${ITEM#system/}"
        fi
    else
        SRC_FILE_PATH="$SRC_BASE/$PART/$ITEM"
    fi

    if [ -e "$SRC_FILE_PATH" ] || [ -L "$SRC_FILE_PATH" ] || [ -e "$SRC_FILE_PATH.00" ]; then
        ADD_TO_WORK_DIR "$SRC_SPEC" "$PART" "$ITEM"
    else
        LOGW "Skipping missing item: [$SRC_SPEC] $PART/$ITEM (checked $SRC_FILE_PATH)"
    fi
}
# ]

# Resolve MediaTek donor firmware: prefer SOURCE_EXTRA_FIRMWARES if set, otherwise use TARGET_FIRMWARE
# (On the S26 Ultra m3q base, TARGET_FIRMWARE SM-A346B serves as the MT6877 donor to avoid downloading it twice.)
MTK_DONOR_FIRMWARE=""
if [ -n "$SOURCE_EXTRA_FIRMWARES" ]; then
    IFS=':' read -r -a SOURCE_EXTRA_FIRMWARES_ARR <<< "$SOURCE_EXTRA_FIRMWARES"
    MTK_DONOR_FIRMWARE="${SOURCE_EXTRA_FIRMWARES_ARR[0]}"
elif [ -n "$TARGET_FIRMWARE" ]; then
    MTK_DONOR_FIRMWARE="$TARGET_FIRMWARE"
fi

if [[ "$MTK_DONOR_FIRMWARE" != "SM-A346"* ]]; then
    LOGE "- Unsupported firmware for MediaTek Compatibility Module: $MTK_DONOR_FIRMWARE"
    exit 1
fi

# UN1CA: this patch is not complete! It relies on the whole build system and modules to produce a working
# MediaTek-compatible image.

MODEL="$(cut -d "/" -f 1 -s <<< "$MTK_DONOR_FIRMWARE")"
REGION="$(cut -d "/" -f 2 -s <<< "$MTK_DONOR_FIRMWARE")"
LOG "- Using MediaTek donor firmware: $MODEL/$REGION (port base: $SOURCE_FIRMWARE)"

LOG_STEP_IN "- Patching system_ext"
# bin, lib64, lib
DELETE_FROM_WORK_DIR "system_ext" "bin"
DELETE_FROM_WORK_DIR "system_ext" "lib64"
[ -e "$WORK_DIR/system_ext/lib" ] && DELETE_FROM_WORK_DIR "system_ext" "lib"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "bin"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "lib64"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "lib"

# usp
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "usp"

# frameworks
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/mediatek-common.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/mediatek-ims-base.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/mediatek-framework.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/CustomPropInterface.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/DataChannelApi.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/duraspeed.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "framework/log-handler.jar"

ADD_JAR_TO_CLASSPATH "bootclasspath" "BOOTCLASSPATH" "/system_ext/framework/mediatek-common.jar"
ADD_JAR_TO_CLASSPATH "bootclasspath" "DEX2OATBOOTCLASSPATH" "/system_ext/framework/mediatek-common.jar"
ADD_JAR_TO_CLASSPATH "bootclasspath" "BOOTCLASSPATH" "/system_ext/framework/mediatek-framework.jar"
ADD_JAR_TO_CLASSPATH "bootclasspath" "DEX2OATBOOTCLASSPATH" "/system_ext/framework/mediatek-framework.jar"
if [ -f "$WORK_DIR/system_ext/framework/mediatek-ims-base.jar" ]; then
    ADD_JAR_TO_CLASSPATH "bootclasspath" "BOOTCLASSPATH" "/system_ext/framework/mediatek-ims-base.jar"
    ADD_JAR_TO_CLASSPATH "bootclasspath" "DEX2OATBOOTCLASSPATH" "/system_ext/framework/mediatek-ims-base.jar"
fi

# etc
DELETE_FROM_WORK_DIR "system_ext" "etc/init"
DELETE_FROM_WORK_DIR "system_ext" "etc/selinux"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "etc/selinux"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "etc/init"

FTP="
a2dp_audio_policy_configuration.xml
a2dp_in_audio_policy_configuration.xml
aee-commit
aee-config
audio_policy_configuration_bluetooth_legacy_hal.xml
audio_policy_configuration_stub.xml
audio_policy_configuration.xml
audio_policy_engine_configuration.xml
audio_policy_engine_default_stream_volumes.xml
audio_policy_engine_product_strategies.xml
audio_policy_engine_stream_volumes.xml
audio_policy_volumes.xml
bluetooth_audio_policy_configuration.xml
custom.conf
default_volume_tables.xml
hearing_aid_audio_policy_configuration.xml
mtklog-config.prop
nr-city.xml
r_submix_audio_policy_configuration.xml
spn-conf.xml
usb_audio_policy_configuration.xml
"

for f in $FTP; do
    SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system_ext" "etc/$f"
done

LOG_STEP_OUT

LOG_STEP_IN "- Patching system"
# etc
DELETE_FROM_WORK_DIR "system" "system/etc/init"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/init"

DELETE_FROM_WORK_DIR "system" "system/etc/vintf"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/vintf"

SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/public.libraries-mtk.txt"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/public.libraries-trustonic.txt"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/public.libraries-camera.samsung.txt"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/public.libraries-arcsoft.txt"

SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/permissions/verizon_net_sip_library.xml"

FTP="
resolution_tuner_app_list.xml
open_msync_app_list.xml
msync_ctrl_table.xml
audio_effects.conf
ams_aal_config.xml
TelephonyLog_dynamic.ds
"

for f in $FTP; do
    SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/etc/$f"
done

# bin, lib64, lib
DELETE_FROM_WORK_DIR "system" "system/bin"
DELETE_FROM_WORK_DIR "system" "system/lib64"
DELETE_FROM_WORK_DIR "system" "system/lib"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/bin"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/lib64"
ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/lib"

VEX_LIBS="
system/lib64/libandroid.vexfwk.samsung.so
system/lib64/libcommon-jni.vexfwk.samsung.so
system/lib64/libimgproc.vexfwk.samsung.so
system/lib64/libmetadata.vexfwk.samsung.so
system/lib64/libndk.vexfwk.samsung.so
system/lib64/libruntime.vexfwk.samsung.so
system/lib64/libsdk-v2-jni.vexfwk.samsung.so
system/lib64/vexfwk_service_aidl-ndk.so
system/lib/libandroid.vexfwk.samsung.so
system/lib/libcommon-jni.vexfwk.samsung.so
system/lib/libimgproc.vexfwk.samsung.so
system/lib/libmetadata.vexfwk.samsung.so
system/lib/libndk.vexfwk.samsung.so
system/lib/libruntime.vexfwk.samsung.so
system/lib/libsdk-v2-jni.vexfwk.samsung.so
system/lib/vexfwk_service_aidl-ndk.so
"
for lib in $VEX_LIBS; do
    SAFE_ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "system" "$lib"
done

SAFE_ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "system" "system/lib64/libsec_camerax_util_jni.camera.samsung.so"
SAFE_ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "system" "system/lib/libsec_camerax_util_jni.camera.samsung.so"
if [ -f "$WORK_DIR/system/system/lib64/libsec_camerax_util_jni.camera.samsung.so" ] && \
        [ -f "$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt" ]; then
    grep -qxF "libsec_camerax_util_jni.camera.samsung.so" "$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt" || \
        echo "libsec_camerax_util_jni.camera.samsung.so" >> "$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt"
fi

DELETE_FROM_WORK_DIR "system" "system/lib64/libtensorflowLite.myfilter.camera.samsung.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libtensorflowlite_inference_api.myfilter.camera.samsung.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libdualcam_portraitlighting_gallery_360_lite.so"

LIBS="
system/lib64/libVideoClassifier.camera.samsung.so
system/lib64/libImageTagger.camera.samsung.so
system/lib64/libsaiv_HprFace_cmh_support_jni.camera.samsung.so
system/lib64/libFace_Landmark_Engine.camera.samsung.so
system/lib64/libHpr_RecFace_dl_v1.0.camera.samsung.so
system/lib64/libStride.camera.samsung.so
system/lib64/libStrideTensorflowLite.camera.samsung.so
system/lib64/extractors/libsapeextractor.so
system/lib64/extractors/libsdffextractor.so
system/lib64/extractors/libsdsfextractor.so
system/lib64/libscalenetpkg.so
system/lib64/libSceneDetector_v1.camera.samsung.so
system/lib64/libimage_enhancement.arcsoft.so
system/lib64/libdualcam_portraitlighting_gallery_360.so
system/lib64/libtensorflowLite.camera.samsung.so
system/lib64/libMyFilter.camera.samsung.so
system/lib64/libtensorflowlite_inference_api.camera.samsung.so
system/lib64/libtensorflowLite2_11_0_dynamic_camera.so
system/lib64/libLttEngine.camera.samsung.so
system/lib64/libAuraRenderer.graphics.samsung.so
system/lib64/libDocShadowRemoval.arcsoft.so
system/lib64/libDeepDocRectify.camera.samsung.so
system/lib64/libImageSegmenter_v1.camera.samsung.so
system/lib64/libstartrail.camera.samsung.so
system/lib64/libdvs.camera.samsung.so
system/lib64/libPetClustering.camera.samsung.so
system/lib64/lib_pet_detection.arcsoft.so
system/lib64/libRelighting_API.camera.samsung.so
system/lib64/libBestPhoto.camera.samsung.so
system/lib64/libae_bracket_hdr.arcsoft.so
system/lib64/libAEBHDR_wrapper.camera.samsung.so
system/lib64/libDualCamBokehCapture.camera.samsung.so
system/lib64/libarcsoft_dualcam_portraitlighting.so
system/lib64/libarcsoft_single_cam_glasses_seg.so
system/lib64/libarcsoft_superresolution_bokeh.so
system/lib64/libdualcam_refocus_image.so
system/lib64/libhigh_dynamic_range_bokeh.so
system/lib64/libhighres_enhancement.arcsoft.so
system/lib64/libHREnhancementAPI.camera.samsung.so
system/lib64/libFaceRecognition.arcsoft.so
system/lib64/libfrtracking_engine.arcsoft.so
system/lib64/libMPISingleRGB40.camera.samsung.so
system/lib64/libMPISingleRGB40Tuning.camera.samsung.so
system/lib64/libAIQSolution_MPISingleRGB40.camera.samsung.so
system/lib64/libAIQSolution_MPI.camera.samsung.so
system/lib64/libLocalTM_pcc.camera.samsung.so
system/lib64/libObjectDetector_v1.camera.samsung.so
system/lib64/libsuperresolution_raw.arcsoft.so
system/lib64/libsuperresolutionraw_wrapper_v2.camera.samsung.so
"
for lib in $LIBS; do
    SAFE_ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "system" "$lib"
done

GTS_LIBS="
system/lib64/libhybridHDR_wrapper.camera.samsung.so
system/lib64/libhybrid_high_dynamic_range.arcsoft.so
system/lib64/libSwIsp_core.camera.samsung.so
system/lib64/libSwIsp_wrapper_v1.camera.samsung.so
system/lib64/libMultiFrameProcessing30.camera.samsung.so
system/lib64/libMultiFrameProcessing30.snapwrapper.camera.samsung.so
system/lib64/libMultiFrameProcessing30Tuning.camera.samsung.so
"
for lib in $GTS_LIBS; do
    SAFE_ADD_TO_WORK_DIR "gts11xx" "system" "$lib"
done

if [ -f "$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt" ]; then
    for lib in \
        libtensorflowLite.camera.samsung.so \
        libtensorflowlite_inference_api.camera.samsung.so \
        libLttEngine.camera.samsung.so \
        libBestPhoto.camera.samsung.so \
        libVideoClassifier.camera.samsung.so \
        libstartrail.camera.samsung.so \
        libObjectDetector_v1.camera.samsung.so \
        libPetClustering.camera.samsung.so \
        libImageSegmenter_v1.camera.samsung.so \
        libSceneDetector_v1.camera.samsung.so \
        libAEBHDR_wrapper.camera.samsung.so \
        libDualCamBokehCapture.camera.samsung.so \
        libHREnhancementAPI.camera.samsung.so \
        libhybridHDR_wrapper.camera.samsung.so \
        libAIQSolution_MPISingleRGB40.camera.samsung.so \
        libMPISingleRGB40.camera.samsung.so \
        libAIQSolution_MPI.camera.samsung.so \
        libSwIsp_wrapper_v1.camera.samsung.so \
        libMultiFrameProcessing30.camera.samsung.so \
        libLocalTM_pcc.camera.samsung.so \
        libsuperresolutionraw_wrapper_v2.camera.samsung.so \
        libdvs.camera.samsung.so \
        libsaiv_HprFace_cmh_support_jni.camera.samsung.so \
        libHpr_RecFace_dl_v1.0.camera.samsung.so \
        libFace_Landmark_Engine.camera.samsung.so; do
        if [ -f "$WORK_DIR/system/system/lib64/$lib" ]; then
            grep -qxF "$lib" "$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt" || \
                echo "$lib" >> "$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt"
        fi
    done
fi

if [ -f "$WORK_DIR/system/system/etc/public.libraries-arcsoft.txt" ]; then
    for lib in \
        lib_pet_detection.arcsoft.so \
        libae_bracket_hdr.arcsoft.so \
        libhybrid_high_dynamic_range.arcsoft.so \
        libimage_enhancement.arcsoft.so \
        libfrtracking_engine.arcsoft.so \
        libFaceRecognition.arcsoft.so \
        libsuperresolution_raw.arcsoft.so; do
        if [ -f "$WORK_DIR/system/system/lib64/$lib" ]; then
            grep -qxF "$lib" "$WORK_DIR/system/system/etc/public.libraries-arcsoft.txt" || \
                echo "$lib" >> "$WORK_DIR/system/system/etc/public.libraries-arcsoft.txt"
        fi
    done
fi

# Frameworks
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/framework/verizon.net.sip.jar"
SAFE_ADD_TO_WORK_DIR "$MODEL/$REGION" "system" "system/framework/msync-lib.jar"

# Remove unsupported features
[ -f "$WORK_DIR/system/system/etc/public.libraries-edensdk.samsung.txt" ] && \
    DELETE_FROM_WORK_DIR "system" "system/etc/public.libraries-edensdk.samsung.txt"

# Disable live blur and Relumino (not stable on MT6877)
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_RELUMINO_EFFECT_FLAG" --delete

# Bluetooth: keep One UI 9 S26U com.android.bt.apex (do not downgrade to One UI 8 gts11xx apex)
if [ "$SOURCE_PLATFORM_SDK_VERSION" -lt "37" ]; then
    SAFE_ADD_TO_WORK_DIR "gts11xx" "system" "system/apex/com.android.bt.apex"
fi

LOG_STEP_OUT

LOG_STEP_IN "- Adding system properties"

# Fix MediaExtractor
DOLBY_LIB_VER="$(GET_PROP "$FW_DIR/${MODEL}_${REGION}/system/system/build.prop" "media.extractor.sec.dolby-lib-version")"
[ -n "$DOLBY_LIB_VER" ] && SET_PROP "system" "media.extractor.sec.dolby-lib-version" "$DOLBY_LIB_VER"
SET_PROP "system" "media.extractor.sec.pcm-32bit" --delete

# MediaTek SSI info
SET_PROP "system" "ro.mediatek.version.branch" "$(GET_PROP "$FW_DIR/${MODEL}_${REGION}/system/system/build.prop" "ro.mediatek.version.branch")"
SET_PROP "system" "ro.mediatek.version.release" "$(GET_PROP "$FW_DIR/${MODEL}_${REGION}/system/system/build.prop" "ro.mediatek.version.release")"
SET_PROP "system" "Build.BRAND" "MTK"
SET_PROP "system" "ro.base_build" "noah"

# MediaTek audio
SET_PROP "system_ext" "ro.audio.ihaladaptervendorextension_enabled" "true"
SET_PROP "system" "ro.audio.ihaladaptervendorextension_enabled" "true"
SET_PROP "system" "ro.audio.usb.period_us" "16000"
SET_PROP "system" "vendor.af.threshold.src_and_effect_count" "5"
SET_PROP "system" "vendor.af.pausewait.enable" "false"
SET_PROP "system" "vendor.af.dynamic.sleeptime.enable" "true"
SET_PROP "system" "ro.audio.flinger_standbytime_ms" "1000"
SET_PROP "system" "persist.audio.deepbuffer_delay" "0"
SET_PROP "system" "ro.camera.sound.forced" "0"
SET_PROP "system" "ro.audio.silent" "0"

# MediaTek surfaceflinger
SET_PROP "system" "debug.sf.enable_gl_backpressure" "0"
SET_PROP "system" "debug.sf.treat_170m_as_sRGB" "1"
SET_PROP "system" "debug.sf.predict_hwc_composition_strategy" "0"
SET_PROP "system" "debug.sf.enable_transaction_tracing" "false"

# MediaTek AEE (Android Exception Enhancement)
SET_PROP "system" "ro.vendor.have_aee_feature" "1"

# MediaTek Connectivity (WLAN/RIL)
SET_PROP "system" "vendor.rild.libpath" "mtk-ril.so"
SET_PROP "system" "vendor.rild.libargs" "-d /dev/ttyC0"
SET_PROP "system" "wifi.interface" "wlan0"
SET_PROP "system" "ro.mediatek.wlan.wsc" "1"
SET_PROP "system" "ro.mediatek.wlan.p2p" "1"
SET_PROP "system" "mediatek.wlan.ctia" "0"
SET_PROP "system" "persist.mtk_telecom_max_ringingcall_number" "1"
SET_PROP "system" "persist.vendor.pco5.radio.ctrl" "0"
SET_PROP "system" "wifi.direct.interface" "p2p0"
SET_PROP "system" "ro.vendor.mtk_telephony_add_on_policy" "0"
SET_PROP "system" "persist.vendor.wfc.sys_wfc_support" "1"
SET_PROP "system" "ro.vendor.customer_logpath" "/data"
SET_PROP "system" "wifi.tethering.interface" "ap0"
SET_PROP "system" "persist.vendor.vzw_device_type" "0"
SET_PROP "system" "ro.vendor.mtk_omacp_support" "1"
SET_PROP "system" "persist.vendor.mtk.vilte.enable" "1"
SET_PROP "system" "persist.vendor.vilte_support" "1"
SET_PROP "system" "persist.vendor.pms_removable" "1"

# MediaTek Media
SET_PROP "system" "media.stagefright.thumbnail.prefer_hw_codecs" "true"
SET_PROP "system" "vendor.mtk_thumbnail_optimization" "true"
SET_PROP "system" "ro.vendor.mtk_flv_playback_support" "1"
SET_PROP "system" "debug.stagefright.c2inputsurface" "-1"

# MediaTek performance framework
SET_PROP "system" "ro.mtk_perf_simple_start_win" "1"
SET_PROP "system" "ro.mtk_perf_fast_start_win" "1"
SET_PROP "system" "ro.mtk_perf_response_time" "1"

# USB
SET_PROP "system" "ro.sys.usb.mtp.whql.enable" "0"
SET_PROP "system" "ro.sys.usb.storage.type" "mtp"
SET_PROP "system" "ro.sys.usb.bicr" "no"
SET_PROP "system" "ro.sys.usb.charging.only" "yes"

# Miscs
SET_PROP "system" "persist.sys.fuse.passthrough.enable" "true"
SET_PROP "system" "ro.iorapd.enable" "false"
SET_PROP "system" "ro.property_service.async_persist_writes" "true"
SET_PROP "system" "persist.vendor.mdlog.flush_log_ratio" "0"
SET_PROP "system" "ro.opengles.version" "196610"
SET_PROP "system" "ro.zygote.preload.enable" "0"
SET_PROP "system" "qemu.hw.mainkeys" "0"
SET_PROP "system" "ro.kernel.zio" "38,108,105,16"

# IPO
SET_PROP "system" "sys.ipo.pwrdncap" "2"
SET_PROP "system" "sys.ipo.disable" "1"

LOG_STEP_OUT

# MTK PictureQuality implementation
# On One UI 9 (SDK 37+, S26 Ultra QCOM base), install the ported api37 MTK smali classes directly
# instead of Fede2782's One UI 8 LSI diff patches.
if [ "$SOURCE_PLATFORM_SDK_VERSION" -ge "37" ]; then
    LOG_STEP_IN "- Applying One UI 9 MTK PictureQuality implementation"
    DECODE_APK "system" "system/framework/framework.jar"
    cp -f "$MODPATH/pictureQuality/api37/framework.jar/smali_classes6/com/samsung/android/displayquality/SemDisplayQualityFeature.smali" \
        "$APKTOOL_DIR/system/framework/framework.jar/smali_classes6/com/samsung/android/displayquality/SemDisplayQualityFeature.smali" || \
        ABORT "Failed to install MTK SemDisplayQualityFeature.smali into framework.jar"

    DECODE_APK "system" "system/framework/services.jar"
    cp -f "$MODPATH/pictureQuality/api37/services.jar/smali_classes2/com/samsung/android/displayquality/SemDisplayQuality.smali" \
        "$APKTOOL_DIR/system/framework/services.jar/smali_classes2/com/samsung/android/displayquality/SemDisplayQuality.smali" || \
        ABORT "Failed to install MTK SemDisplayQuality.smali into services.jar"
    cp -f "$MODPATH/pictureQuality/api37/services.jar/smali_classes2/com/samsung/android/displayquality/PictureQualityHelper.smali" \
        "$APKTOOL_DIR/system/framework/services.jar/smali_classes2/com/samsung/android/displayquality/PictureQualityHelper.smali" || \
        ABORT "Failed to install MTK PictureQualityHelper.smali into services.jar"
    LOG_STEP_OUT
else
    APPLY_PATCH "system" "system/framework/framework.jar" "$MODPATH/pictureQuality/framework.jar/0001-Implement-MTK-PictureQuality.patch"
    APPLY_PATCH "system" "system/framework/services.jar" "$MODPATH/pictureQuality/services.jar/0001-Implement-MTK-PictureQuality.patch"
fi

unset MODEL REGION MTK_DONOR_FIRMWARE FTP VEX_LIBS LIBS GTS_LIBS DOLBY_LIB_VER SOURCE_EXTRA_FIRMWARES_ARR
unset -f ADD_JAR_TO_CLASSPATH SAFE_ADD_TO_WORK_DIR
