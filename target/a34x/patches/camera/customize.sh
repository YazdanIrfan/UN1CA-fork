# Fix 0.5x ultra-wide lens switching, 1x zoom mapping, and front wide-angle toggle on Galaxy A34 5G
# Without seamless zoom, EngineImpl.E(BACK_WIDE) (Ln8/e0;->E(Lj9/x;)I) queries physical
# camera 50's minZoomRatio (1.0f -> 1000) instead of 500 (0.5x). Returning 500 from
# BaseZoomController.e() alone only fixed the zoom button list UI, leaving CameraSettings.B()
# and ZoomPresenter at 1000 — which caused 0.5x to animate digital zoom, 1x to switch to
# camera 50, and front wide-angle (1000) to be mistaken for BACK_WIDE lens switching.
# Returning 500 when lens == BACK_WIDE in Ln8/e0;->E(Lj9/x;)I fixes all callers uniformly.
SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
    "smali_classes2/n8/e0.smali" "replace" \
    "E(Lj9/x;)I" \
    "iget-object p0, p0, Ln8/e0;->r:Ln8/w1;" \
    $'    sget-object v0, Lj9/x;->BACK_WIDE:Lj9/x;\n\n    if-ne p1, v0, :cond_orig\n\n    const/16 p0, 0x1f4\n\n    return p0\n\n    :cond_orig\n    iget-object p0, p0, Ln8/e0;->r:Ln8/w1;'

SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
    "smali_classes2/vc/k.smali" "return" \
    "B()I" "500"
