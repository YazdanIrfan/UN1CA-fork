.class public Lio/mesalabs/unica/settings/applock/AppLockPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "AppLockPreferenceController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 8
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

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

.method public getSummary()Ljava/lang/CharSequence;
    .registers 4

    .line 18
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isAppLockEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 19
    const-string v0, "Off"

    return-object v0

    .line 21
    :cond_b
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->getLockedPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    .line 22
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    const-string v0, "On (1 app)"

    goto :goto_34

    :cond_1b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "On ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " apps)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_34
    return-object v0
.end method
