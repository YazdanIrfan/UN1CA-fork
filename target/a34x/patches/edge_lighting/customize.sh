# Fix Edge Lighting corner radius
# Remove SM-M127 support to support SM-A346 instead
if ! SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes2/com/android/systemui/edgelighting/effect/view/DrawEdgeLayout.smali" "replace" \
    "dispatchDraw(Landroid/graphics/Canvas;)V" \
    "SM-M127" \
    "SM-A346"; then
    LOGW "Edge Lighting DrawEdgeLayout patch skipped (needs One UI 9 check)"
fi

if [ -f "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/values/dimens.xml" ]; then
    LOG "- Patching /system_ext/priv-app/SystemUI/SystemUI.apk/res/values/dimens.xml"
    EVAL "sed -i \"s/<dimen name\=\\\"sm_m127\\\">36.0dp<\/dimen>/<dimen name\=\\\"sm_a346\\\">40.0dp<\/dimen>/\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/values/dimens.xml\""
fi
if [ -f "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/values/public.xml" ]; then
    LOG "- Patching /system_ext/priv-app/SystemUI/SystemUI.apk/res/values/public.xml"
    EVAL "sed -i \"s/<public type\=\\\"dimen\\\" name\=\\\"sm_m127\\\"/<public type\=\\\"dimen\\\" name\=\\\"sm_a346\\\"/\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/values/public.xml\""
fi

SET_PROP "system" "ro.factory.model" "SM-A346B"
