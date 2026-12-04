.class public Lio/mesalabs/unica/settings/applock/AppLockEnablePreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "AppLockEnablePreferenceController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 9
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 10
    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 14
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .registers 2

    .line 19
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockEnablePreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isAppLockEnabled(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public setChecked(Z)Z
    .registers 4

    .line 24
    if-eqz p1, :cond_2c

    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockEnablePreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isDeviceSecure(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 26
    :try_start_a
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockEnablePreferenceController;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Screen lock required"

    .line 27
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Set up a PIN, pattern, or password in Lock screen settings before enabling App Lock."

    .line 28
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 29
    const v0, 0x104000a

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 30
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_28
    .catchall {:try_start_a .. :try_end_28} :catchall_29

    .line 32
    goto :goto_2a

    .line 31
    :catchall_29
    move-exception p1

    .line 33
    :goto_2a
    const/4 p1, 0x0

    return p1

    .line 35
    :cond_2c
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockEnablePreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->setAppLockEnabled(Landroid/content/Context;Z)V

    .line 36
    const/4 p1, 0x1

    return p1
.end method
