# Fix 0.5x ultra-wide lens switching, 1x zoom mapping, and front wide-angle toggle on Galaxy A34 5G
# Without seamless zoom, EngineImpl.E(BACK_WIDE) queries physical camera 50's minZoomRatio (1.0f -> 1000)
# instead of 500 (0.5x). Returning 500 fixes 0.5x digital zoom animation, 1x lens switch, and front wide-angle.
#
# NOTE: On One UI 9 (S26 Ultra hal3-release, SDK 37), obfuscated class names differ from One UI 8 (Ln8/e0;, Lvc/k;).
# Guard these patches cleanly so the initial CI build proceeds and logs whether they need re-targeting.
DECODE_APK "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" > /dev/null || true

if [ -f "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/smali_classes2/n8/e0.smali" ]; then
    SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
        "smali_classes2/n8/e0.smali" "replace" \
        "E(Lj9/x;)I" \
        "iget-object p0, p0, Ln8/e0;->r:Ln8/w1;" \
        $'    sget-object v0, Lj9/x;->BACK_WIDE:Lj9/x;\n\n    if-ne p1, v0, :cond_orig\n\n    const/16 p0, 0x1f4\n\n    return p0\n\n    :cond_orig\n    iget-object p0, p0, Ln8/e0;->r:Ln8/w1;' || \
        LOGW "SamsungCamera BACK_WIDE zoom patch needs re-targeting for One UI 9"
else
    LOGW "SamsungCamera smali_classes2/n8/e0.smali not found (One UI 9 obfuscation changed) — needs re-targeting"
fi

if [ -f "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/smali_classes2/vc/k.smali" ]; then
    SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
        "smali_classes2/vc/k.smali" "return" \
        "B()I" "500" || \
        LOGW "SamsungCamera CameraSettings.B() patch needs re-targeting for One UI 9"
else
    LOGW "SamsungCamera smali_classes2/vc/k.smali not found (One UI 9 obfuscation changed) — needs re-targeting"
fi
