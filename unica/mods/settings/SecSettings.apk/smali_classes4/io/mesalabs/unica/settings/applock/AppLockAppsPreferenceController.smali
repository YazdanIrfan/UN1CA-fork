.class public Lio/mesalabs/unica/settings/applock/AppLockAppsPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "AppLockAppsPreferenceController.java"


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
    .registers 3

    .line 18
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->getLockedPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    .line 19
    if-nez v0, :cond_f

    .line 20
    const-string v0, "No apps locked"

    return-object v0

    .line 22
    :cond_f
    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    const-string v0, "1 app locked"

    goto :goto_28

    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " apps locked"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_28
    return-object v0
.end method
