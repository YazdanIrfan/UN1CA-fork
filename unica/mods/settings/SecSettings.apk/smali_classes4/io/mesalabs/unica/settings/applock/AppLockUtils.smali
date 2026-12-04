.class public Lio/mesalabs/unica/settings/applock/AppLockUtils;
.super Ljava/lang/Object;
.source "AppLockUtils.java"


# static fields
.field public static final KEY_ENABLED:Ljava/lang/String; = "unica_applock_enabled"

.field public static final KEY_HIDE_RECENTS:Ljava/lang/String; = "unica_applock_hide_recents"

.field public static final KEY_PACKAGES:Ljava/lang/String; = "unica_applock_packages"

.field public static final KEY_UNLOCKED:Ljava/lang/String; = "unica_applock_unlocked"

.field private static final PROTECTED_PACKAGES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 18
    new-instance v0, Ljava/util/HashSet;

    const-string v14, "com.samsung.android.honeyboard"

    const-string v15, "com.google.android.inputmethod.latin"

    const-string v1, "android"

    const-string v2, "com.android.settings"

    const-string v3, "com.android.systemui"

    const-string v4, "com.sec.android.app.launcher"

    const-string v5, "com.samsung.android.biometrics.app.setting"

    const-string v6, "com.android.phone"

    const-string v7, "com.samsung.android.dialer"

    const-string v8, "com.samsung.android.incallui"

    const-string v9, "com.android.providers.settings"

    const-string v10, "com.google.android.permissioncontroller"

    const-string v11, "com.android.permissioncontroller"

    const-string v12, "com.android.packageinstaller"

    const-string v13, "com.samsung.android.packageinstaller"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lio/mesalabs/unica/settings/applock/AppLockUtils;->PROTECTED_PACKAGES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addLockedPackage(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 108
    invoke-static {p1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isProtectedPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 109
    return-void

    .line 111
    :cond_7
    invoke-static {p0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->getLockedPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 112
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 113
    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->saveLockedPackages(Landroid/content/Context;Ljava/util/Set;)V

    .line 115
    :cond_14
    return-void
.end method

.method public static getLockedPackages(Landroid/content/Context;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 90
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 92
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "unica_applock_packages"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 93
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_37

    .line 94
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 95
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1d
    if-ge v2, v1, :cond_37

    aget-object v3, p0, v2

    .line 96
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 97
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_34

    invoke-static {v3}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isProtectedPackage(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_34

    .line 98
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_38

    .line 95
    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 103
    :cond_37
    goto :goto_39

    .line 102
    :catchall_38
    move-exception p0

    .line 104
    :goto_39
    return-object v0
.end method

.method public static isAppLockEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 58
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "unica_applock_enabled"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_10

    const/4 v1, 0x1

    if-ne p0, v1, :cond_f

    move v0, v1

    :cond_f
    return v0

    .line 59
    :catchall_10
    move-exception p0

    .line 60
    return v0
.end method

.method public static isDeviceSecure(Landroid/content/Context;)Z
    .registers 3

    .line 49
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    .line 50
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_13

    if-eqz p0, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0

    .line 51
    :catchall_13
    move-exception p0

    .line 52
    return v0
.end method

.method public static isHideRecentsEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 76
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "unica_applock_hide_recents"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_10

    if-ne p0, v0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0

    .line 77
    :catchall_10
    move-exception p0

    .line 78
    return v0
.end method

.method public static isProtectedPackage(Ljava/lang/String;)Z
    .registers 3

    .line 37
    const/4 v0, 0x1

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_28

    .line 40
    :cond_a
    sget-object v1, Lio/mesalabs/unica/settings/applock/AppLockUtils;->PROTECTED_PACKAGES:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 41
    return v0

    .line 43
    :cond_13
    const-string v1, "com.android.systemui"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 44
    const-string v1, "com.samsung.android.biometrics"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_24

    goto :goto_26

    :cond_24
    const/4 v0, 0x0

    goto :goto_27

    :cond_26
    :goto_26
    nop

    .line 43
    :goto_27
    return v0

    .line 38
    :cond_28
    :goto_28
    return v0
.end method

.method public static markPackageUnlocked(Landroid/content/Context;Ljava/lang/String;)V
    .registers 10

    .line 132
    const-string v0, "unica_applock_unlocked"

    if-eqz p1, :cond_4e

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_4e

    .line 136
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 137
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 138
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_4c

    const-string v4, ","

    if-nez v3, :cond_3a

    .line 139
    :try_start_20
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v5, 0x0

    :goto_26
    if-ge v5, v3, :cond_3a

    aget-object v6, v1, v5

    .line 140
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 141
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_37

    .line 142
    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    :cond_37
    add-int/lit8 v5, v5, 0x1

    goto :goto_26

    .line 146
    :cond_3a
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {v4, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_4b
    .catchall {:try_start_20 .. :try_end_4b} :catchall_4c

    .line 150
    :cond_4b
    goto :goto_4d

    .line 149
    :catchall_4c
    move-exception p0

    .line 151
    :goto_4d
    return-void

    .line 133
    :cond_4e
    :goto_4e
    return-void
.end method

.method public static removeLockedPackage(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 118
    invoke-static {p0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->getLockedPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 119
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 120
    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->saveLockedPackages(Landroid/content/Context;Ljava/util/Set;)V

    .line 122
    :cond_d
    return-void
.end method

.method private static saveLockedPackages(Landroid/content/Context;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 126
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_applock_packages"

    const-string v1, ","

    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 128
    goto :goto_11

    .line 127
    :catchall_10
    move-exception p0

    .line 129
    :goto_11
    return-void
.end method

.method public static setAppLockEnabled(Landroid/content/Context;Z)V
    .registers 5

    .line 66
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_applock_enabled"

    if-eqz p1, :cond_a

    const/4 v2, 0x1

    goto :goto_b

    :cond_a
    const/4 v2, 0x0

    :goto_b
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 67
    if-nez p1, :cond_1b

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "unica_applock_unlocked"

    const-string v0, ""

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 71
    :cond_1b
    goto :goto_1d

    .line 70
    :catchall_1c
    move-exception p0

    .line 72
    :goto_1d
    return-void
.end method

.method public static setHideRecentsEnabled(Landroid/content/Context;Z)V
    .registers 3

    .line 84
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_applock_hide_recents"

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 86
    goto :goto_10

    .line 85
    :catchall_f
    move-exception p0

    .line 87
    :goto_10
    return-void
.end method
