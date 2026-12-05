# Show battery regulatory info in Settings
# Requires SEM_BATTERY_PROPERTY_IC_AUTHENTICATION_RESULT support
if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS")" ]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS" --delete
fi
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY" "TRUE"

SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;' \
    'invoke-virtual {p0, p1}, Landroid/app/Application;->attach(Landroid/content/Context;)V' \
    '    invoke-virtual {p0, p1}, Landroid/app/Application;->attach(Landroid/content/Context;)V\n\n    invoke-static {p1}, Lio/mesalabs/unica/SamsungPropsHooks;->init(Landroid/content/Context;)V' \
    > /dev/null
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
    'invoke-virtual {p0, p3}, Landroid/app/Application;->attach(Landroid/content/Context;)V' \
    '    invoke-virtual {p0, p3}, Landroid/app/Application;->attach(Landroid/content/Context;)V\n\n    invoke-static {p3}, Lio/mesalabs/unica/SamsungPropsHooks;->init(Landroid/content/Context;)V' \
    > /dev/null

DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"

# Disable stock OTA references
if [ ! -f "$WORK_DIR/system/system/priv-app/ChoiDujour/ChoiDujour.apk" ]; then
    SW_UTILS="smali_classes3/com/samsung/android/settings/softwareupdate/SoftwareUpdateUtils.smali"
    [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$SW_UTILS" ] && SW_UTILS="smali_classes5/com/samsung/android/settings/softwareupdate/SoftwareUpdateUtils.smali"
    if [ -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$SW_UTILS" ] && grep -q "isOTAUpgradeAllowed" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$SW_UTILS"; then
        SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
            "$SW_UTILS" "return" \
            'isOTAUpgradeAllowed(Landroid/content/Context;)Z' \
            'false'
    fi
fi

# Always show One UI minor version
ONEUI_CONTROLLER="smali_classes3/com/samsung/android/settings/deviceinfo/softwareinfo/OneUIVersionPreferenceController.smali"
[ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$ONEUI_CONTROLLER" ] && ONEUI_CONTROLLER="smali_classes5/com/samsung/android/settings/deviceinfo/softwareinfo/OneUIVersionPreferenceController.smali"
if [ -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$ONEUI_CONTROLLER" ]; then
    SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "$ONEUI_CONTROLLER" "replace" \
        'isDeviceWithMicroVersion()Z' \
        'move-result p0' \
        'const/4 p0, 0x1'
fi

# Show real device model number
MODEL_GETTER="smali_classes3/com/samsung/android/settings/deviceinfo/aboutphone/ModelNameGetter.smali"
[ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$MODEL_GETTER" ] && MODEL_GETTER="smali_classes5/com/samsung/android/settings/deviceinfo/aboutphone/ModelNameGetter.smali"
if [ -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$MODEL_GETTER" ]; then
    SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "$MODEL_GETTER" "replace" \
        'getModelName()Ljava/lang/String;' \
        'ro.product.model' \
        'ro.boot.em.model'
fi

LOG_STEP_IN "- Adding UN1CA Settings"

# Dynamically patch SecSettings
# - Add missing/non-xml files in place
# - Patch existing files
#   - Use the first line of the file to tell sed how to apply the rest of the content
#   - Exception made for files under *res/values* where the "resources" tag gets nuked
while IFS= read -r f; do
    f="${f//$MODPATH\/SecSettings.apk\//}"

    if [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] || \
            [[ "$f" != *".xml" ]]; then
        LOG "- Adding \"$f\" to /system/system/priv-app/SecSettings.apk"
        EVAL "mkdir -p \"$(dirname "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f")\""
        EVAL "cp -a \"$MODPATH/SecSettings.apk/${f//\$/\\$}\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/${f//\$/\\$}\""
    else
        LOG "- Patching \"$f\" in /system/system/priv-app/SecSettings.apk"
        if [[ "$f" == *"res/values"* ]]; then
            PATCH_INST="/<\/resources>/i"
            CONTENT="$(sed -e "/?xml/d" -e "/resources>/d" "$MODPATH/SecSettings.apk/$f")"
        else
            PATCH_INST="$(head -n 1 "$MODPATH/SecSettings.apk/$f")"
            CONTENT="$(tail -n +2 "$MODPATH/SecSettings.apk/$f")"
        fi
        CONTENT="$(sed -e "s/\"/\\\\\"/g" -e "s/\\$/\\\\$/g" -e "s/ /\\\ /g" -e "s/\\\\n/\\\\\\\\\n/g" <<< "$CONTENT")"
        CONTENT="$(sed -E ':a;N;$!ba;s/\r{0,1}\n/\\n/g' <<< "$CONTENT")"
        EVAL "sed -i \"$PATCH_INST $CONTENT\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f\""
    fi
done < <(find "$MODPATH/SecSettings.apk" -type f)

# Add UN1CA Settings SearchIndexableData registrations
SEARCH_INDEX_RESOURCES="$(
    find "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" \
        -path '*/com/android/settings/search/SearchFeatureProviderImpl$$ExternalSyntheticLambda0.smali' \
        -print -quit
)"
if [ -n "$SEARCH_INDEX_RESOURCES" ]; then
    LOG "- Patching Settings search index providers in /system/system/priv-app/SecSettings.apk"
    SEARCH_INDEX_RESOURCES_SMALI="${SEARCH_INDEX_RESOURCES#$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/}"

    ADD_UNICA_SETTINGS_SEARCH_INDEX_DATA_PROVIDER()
    {
        local FRAGMENT="$1"

        if grep -q "L$FRAGMENT;->SEARCH_INDEX_DATA_PROVIDER" "$SEARCH_INDEX_RESOURCES"; then
            return 0
        fi

        local FRAGMENT_FILE
        FRAGMENT_FILE="$(find "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" -path "*/${FRAGMENT}.smali" -print -quit)"
        if [ -z "$FRAGMENT_FILE" ] || ! grep -q "SEARCH_INDEX_DATA_PROVIDER" "$FRAGMENT_FILE"; then
            return 0
        fi

        SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
            "$SEARCH_INDEX_RESOURCES_SMALI" "replace" \
            'invoke()Ljava/lang/Object;' \
            'new-instance v0, Lcom/android/settingslib/spa/search/SearchIndexableDataConverter;' \
            "    new-instance v0, Lcom/android/settingslib/search/SearchIndexableData;\n\n    const-class v1, L$FRAGMENT;\n\n    sget-object v2, L$FRAGMENT;->SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;\n\n    invoke-direct {v0, v1, v2}, Lcom/android/settingslib/search/SearchIndexableData;-><init>(Ljava/lang/Class;Lcom/android/settingslib/search/Indexable\$SearchIndexProvider;)V\n\n    invoke-virtual {p0, v0}, Lcom/android/settingslib/search/SearchIndexableResourcesBase;->addIndex(Lcom/android/settingslib/search/SearchIndexableData;)V\n\n    new-instance v0, Lcom/android/settingslib/spa/search/SearchIndexableDataConverter;" \
            > /dev/null
    }

    for f in \
        "io/mesalabs/unica/settings/UnicaSettingsFragment" \
        "io/mesalabs/unica/settings/extra/ExtraSettingsFragment" \
        "io/mesalabs/unica/settings/spoof/SpoofSettingsFragment" \
        "io/mesalabs/unica/settings/ui/UISettingsFragment" \
        "io/mesalabs/unica/settings/applock/AppLockSettingsFragment"; do
        ADD_UNICA_SETTINGS_SEARCH_INDEX_DATA_PROVIDER "$f" || return 1
    done
fi

# Mark UN1CA Settings fragments as valid
LOG "- Patching \"smali/com/android/settings/SettingsActivity.smali\" in /system/system/priv-app/SecSettings.apk"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali/com/android/settings/SettingsActivity.smali" "replace" \
    'isValidFragment(Ljava/lang/String;)Z' \
    'const/4 p0, 0x0' \
    'const-string v0, "io.mesalabs.unica."\n\n    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z\n\n    move-result v0\n\n    if-eqz v0, :cond_unica_valid\n\n    const/4 v0, 0x1\n\n    return v0\n\n    :cond_unica_valid\n    const/4 p0, 0x0' \
    > /dev/null

if [ -f "$WORK_DIR/system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" ]; then
    DECODE_APK "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
    TOP_KEYS="smali_classes2/com/samsung/android/settings/intelligence/search/categorizing/TopLevelKeysCollector.smali"
    if [ -f "$APKTOOL_DIR/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk/$TOP_KEYS" ]; then
        LOG "- Patching \"$TOP_KEYS\" in /system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
        if grep -q "filled-new-array/range {v1 .. v36}" "$APKTOOL_DIR/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk/$TOP_KEYS"; then
            SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
                "$TOP_KEYS" "replace" \
                '<init>(Landroid/content/Context;)V' \
                '.locals 37' \
                '.locals 38' \
                > /dev/null
            SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
                "$TOP_KEYS" "replace" \
                '<init>(Landroid/content/Context;)V' \
                'filled-new-array/range {v1 .. v36}, [Ljava/lang/String;' \
                '    const-string v37, "top_level_unica"\n\n    filled-new-array/range {v1 .. v37}, [Ljava/lang/String;' \
                > /dev/null
        elif grep -q "filled-new-array/range {v1 .. v35}" "$APKTOOL_DIR/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk/$TOP_KEYS"; then
            SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
                "$TOP_KEYS" "replace" \
                '<init>(Landroid/content/Context;)V' \
                '.locals 36' \
                '.locals 37' \
                > /dev/null
            SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
                "$TOP_KEYS" "replace" \
                '<init>(Landroid/content/Context;)V' \
                'filled-new-array/range {v1 .. v35}, [Ljava/lang/String;' \
                '    const-string v36, "top_level_unica"\n\n    filled-new-array/range {v1 .. v36}, [Ljava/lang/String;' \
                > /dev/null
        fi
    fi
fi

# Show Vulkan renderer toggle if required
if [[ "$(GET_PROP "ro.hwui.use_vulkan")" != "true" ]]; then
    SET_PROP "system" "persist.sys.unica.vulkan" "false"
fi

# Patch services.jar for UN1CA App Lock (invariant across firmware builds)
DECODE_APK "system" "system/framework/services.jar"
python3 - <<'PY' || exit 1
import os, re, sys

services_dir = os.path.join(os.environ["APKTOOL_DIR"], "system/framework/services.jar")

def find_smali(rel_suffix):
    for root in ("smali", "smali_classes2", "smali_classes3"):
        p = os.path.join(services_dir, root, rel_suffix)
        if os.path.isfile(p):
            return p
    sys.exit(f"Error: {rel_suffix} not found in services.jar")

# 1. ActivityStarter.smali
as_path = find_smali("com/android/server/wm/ActivityStarter.smali")
with open(as_path, "r", encoding="utf-8") as f:
    content = f.read()

if "UnicaAppLockManager" not in content:
    pattern = re.compile(
        r'([ \t]*if-eqz v13, :cond_[A-Za-z0-9_]+\s*\n\s*iget-object v2, v13, Landroid/content/pm/ResolveInfo;->auxiliaryInfo:Landroid/content/pm/AuxiliaryResolveInfo;)'
    )
    hook = """    if-eqz v4, :cond_unica_applock_skip

    iget-object v1, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v2, v3, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v2, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->isPackageLocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_unica_applock_skip

    invoke-static {v1, v5}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->buildConfirmIntent(Ljava/lang/String;Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object v2

    iget-object v1, v3, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-static {v1, v2, v8}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->resolveConfirmIntent(Lcom/android/server/wm/ActivityTaskSupervisor;Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_unica_applock_skip

    iget-object v0, v3, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-static {v0, v2, v1, v12}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->resolveConfirmActivityInfo(Lcom/android/server/wm/ActivityTaskSupervisor;Landroid/content/Intent;Landroid/content/pm/ResolveInfo;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_unica_applock_skip

    move-object v5, v2

    move-object v4, v0

    move-object v13, v1

    :cond_unica_applock_skip
"""
    content, count = pattern.subn(lambda m: hook + m.group(1), content, count=1)
    if count != 1:
        sys.exit(f"Error: Expected 1 auxiliaryInfo match in ActivityStarter.smali, got {count}")
    with open(as_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)
    print("Patched ActivityStarter.smali for UN1CA App Lock")

# 2. PhoneWindowManager.smali (clear unlocked cache on screen off)
pwm_path = find_smali("com/android/server/policy/PhoneWindowManager.smali")
with open(pwm_path, "r", encoding="utf-8") as f:
    content = f.read()

if "UnicaAppLockManager" not in content:
    pattern = re.compile(
        r'(iput-object p2, p1, Lcom/android/server/policy/DisplayFoldDurationLogger;->mLastChanged:Ljava/lang/Long;\s*\n\s*:cond_[A-Za-z0-9_]+\s*\n)([ \t]*sget-boolean p1, Lcom/samsung/android/rune/CoreRune;->FW_APPLOCK:Z)'
    )
    hook = """    iget-object p1, p0, Lcom/android/server/policy/PhoneWindowManager;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->onScreenOff(Landroid/content/Context;)V

"""
    content, count = pattern.subn(lambda m: m.group(1) + hook + m.group(2), content, count=1)
    if count != 1:
        sys.exit(f"Error: Expected 1 FW_APPLOCK match in PhoneWindowManager.smali, got {count}")
    with open(pwm_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)
    print("Patched PhoneWindowManager.smali for UN1CA App Lock")

# 3. AbsAppSnapshotController.smali (hide locked app previews in Recents)
snap_path = find_smali("com/android/server/wm/AbsAppSnapshotController.smali")
with open(snap_path, "r", encoding="utf-8") as f:
    content = f.read()

if "UnicaAppLockManager" not in content:
    pattern = re.compile(
        r'([ \t]*invoke-virtual \{p0, p1\}, Lcom/android/server/wm/AbsAppSnapshotController;->getTopActivity\(Lcom/android/server/wm/WindowContainer;\)Lcom/android/server/wm/ActivityRecord;\s*\n\s*move-result-object p0\s*\n\s*if-eqz p0, :cond_[A-Za-z0-9_]+\s*\n)([ \t]*iget-boolean p1, p0, Lcom/android/server/wm/ActivityRecord;->mEnableRecentsScreenshot:Z)'
    )
    ctx_hook = """    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

"""
    check_hook = """    iget-object p1, p0, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    invoke-static {v0, p1}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->shouldHideSnapshot(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_unica_snap_ok

    const/4 p0, 0x1

    return p0

    :cond_unica_snap_ok
"""
    content, count = pattern.subn(lambda m: ctx_hook + m.group(1) + check_hook + m.group(2), content, count=1)
    if count != 1:
        sys.exit(f"Error: Expected 1 mEnableRecentsScreenshot match in AbsAppSnapshotController.smali, got {count}")
    with open(snap_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)
    print("Patched AbsAppSnapshotController.smali for UN1CA App Lock")

# 4. ActivityTaskManagerService.smali (intercept launches from Recents)
atms_path = find_smali("com/android/server/wm/ActivityTaskManagerService.smali")
with open(atms_path, "r", encoding="utf-8") as f:
    content = f.read()

if "UnicaAppLockManager" not in content:
    pattern = re.compile(
        r'(\.method public final startActivityFromRecents\(ILandroid/os/Bundle;\)I[\s\S]*?:try_start_[A-Za-z0-9_]+\s*\n)([ \t]*iget-object v3, p0, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;)'
    )
    hook = """    invoke-static {p0, p1}, Lio/mesalabs/unica/applock/UnicaAppLockManager;->interceptRecentsLaunch(Lcom/android/server/wm/ActivityTaskManagerService;I)Z

    move-result v0

    if-eqz v0, :cond_unica_recents_ok

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :cond_unica_recents_ok
"""
    content, count = pattern.subn(lambda m: m.group(1) + hook + m.group(2), content, count=1)
    if count != 1:
        sys.exit(f"Error: Expected 1 startActivityFromRecents match in ActivityTaskManagerService.smali, got {count}")
    with open(atms_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)
    print("Patched ActivityTaskManagerService.smali for UN1CA App Lock")
PY

unset PATCH_INST CONTENT SW_UTILS ONEUI_CONTROLLER MODEL_GETTER TOP_KEYS

LOG_STEP_OUT
