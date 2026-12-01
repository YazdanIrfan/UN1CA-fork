# Fix 0.5x ultra-wide zoom button missing and colliding with 1x on Galaxy A34 5G
# Without seamless zoom, BaseZoomController.e() queries physical camera 50's
# minZoomRatio (1.0f -> 1000), causing BACK_CAMERA_ZOOM_WIDE to take the 1000 (1x)
# slot and deduplicate BACK_CAMERA_ZOOM_NORMAL (1000). Returning 500 (0.5x) restores
# the 0.5x button and keeps 1x mapped to the main wide sensor (cameraId 0).
SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
    "smali_classes2/cd/a.smali" "return" \
    "e()I" "500"
