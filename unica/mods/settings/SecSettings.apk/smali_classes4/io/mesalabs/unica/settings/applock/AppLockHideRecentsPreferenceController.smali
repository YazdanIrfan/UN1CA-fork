.class public Lio/mesalabs/unica/settings/applock/AppLockHideRecentsPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "AppLockHideRecentsPreferenceController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 8
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 9
    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 13
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .registers 2

    .line 18
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockHideRecentsPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isHideRecentsEnabled(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public setChecked(Z)Z
    .registers 3

    .line 23
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockHideRecentsPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->setHideRecentsEnabled(Landroid/content/Context;Z)V

    .line 24
    const/4 p1, 0x1

    return p1
.end method
