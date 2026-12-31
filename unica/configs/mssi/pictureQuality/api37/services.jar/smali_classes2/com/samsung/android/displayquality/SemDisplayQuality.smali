.class public Lcom/samsung/android/displayquality/SemDisplayQuality;
.super Lcom/samsung/android/displayquality/SemDisplayQualityAP;
.source "qb/116133618 7f12f344d16bdb95c381cda6112ef02ed6bc0324fbdcd02f0caaa6f56e885f01"


# static fields
.field private static final AAL_DRE_ON:I = 0x4

.field private static final AAL_ESS_DRE_ON:I = 0x6

.field private static final AAL_ESS_ON:I = 0x2

.field private static final AAL_OFF:I = 0x0

.field private static final PICTURE_MODE_NATURAL:I = 0x0

.field private static final PICTURE_MODE_VIVID:I = 0x1

.field private static final PROP_AAL_SUPPORT:Ljava/lang/String; = "ro.vendor.mtk_aal_support"

.field private static final PROP_PQ_SUPPORT:Ljava/lang/String; = "ro.vendor.mtk_pq_support"

.field private static final SUPPORTED:Ljava/lang/String; = "1"

.field private static final TAG:Ljava/lang/String; = "SemDisplayQualityMtk"

.field private static final mSupportDPDebug:Z

.field private static final mSupportDpBackOff:Z

.field private static final mSupportDpRatio:Z

.field private static final mSupportOutdoor:Z

.field private static final mSupportVividPlus:Z


# instance fields
.field private dpHelper:Lcom/samsung/android/displayport/DisplayportHelper;

.field private mCurAALMode:I

.field private mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQualityFeature;->OUTDOOR_VISIBILITY_SUPPORT:Z

    sput-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportOutdoor:Z

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQualityFeature;->VIVID_PLUS_SUPPORT:Z

    sput-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportVividPlus:Z

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQualityFeature;->DP_BACKOFF_SUPPORT:Z

    sput-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDpBackOff:Z

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQualityFeature;->DP_RATIO_SUPPORT:Z

    sput-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDpRatio:Z

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQualityFeature;->DP_DEBUG_SUPPORT:Z

    sput-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDPDebug:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0, p1}, Lcom/samsung/android/displayquality/SemDisplayQualityAP;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;

    iput-object v0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->dpHelper:Lcom/samsung/android/displayport/DisplayportHelper;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "outdoor: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportOutdoor:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", vivid+: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportVividPlus:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "SemDisplayQualityMtk"

    invoke-static {v3, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "dp ratio: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v4, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDpRatio:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", dp debug: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v5, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDPDebug:Z

    invoke-static {v3, v0, v5}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/StringBuilder;Z)V

    if-nez v4, :cond_0

    if-nez v5, :cond_0

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDpBackOff:Z

    if-eqz v0, :cond_3

    :cond_0
    invoke-static {p1}, Lcom/samsung/android/displayport/DisplayportHelper;->getInstance(Landroid/content/Context;)Lcom/samsung/android/displayport/DisplayportHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->dpHelper:Lcom/samsung/android/displayport/DisplayportHelper;

    iget-boolean v0, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->DEBUG:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz v5, :cond_1

    invoke-virtual {p1}, Lcom/samsung/android/displayport/DisplayportHelper;->startDPDebug()V

    :cond_1
    iget-object p1, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->dpHelper:Lcom/samsung/android/displayport/DisplayportHelper;

    if-eqz p1, :cond_2

    if-eqz v4, :cond_2

    invoke-virtual {p1}, Lcom/samsung/android/displayport/DisplayportHelper;->startDPRatioChanger()V

    :cond_2
    iget-object p1, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->dpHelper:Lcom/samsung/android/displayport/DisplayportHelper;

    if-eqz p1, :cond_3

    sget-boolean v0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mSupportDpBackOff:Z

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/samsung/android/displayport/DisplayportHelper;->startDPBackOff()V

    :cond_3
    if-nez v1, :cond_4

    const-string/jumbo p0, "OUTDOOR_VISIBILITY not support"

    invoke-static {v3, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->isDRESupport()Z

    move-result p1

    if-nez p1, :cond_5

    const-string p0, "AAL DRE not support"

    invoke-static {v3, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5
    new-instance p1, Lcom/samsung/android/displayquality/PictureQualityHelper;

    invoke-direct {p1}, Lcom/samsung/android/displayquality/PictureQualityHelper;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;

    invoke-virtual {p1}, Lcom/samsung/android/displayquality/PictureQualityHelper;->getPQtAALFunction()I

    move-result p1

    iput p1, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mCurAALMode:I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "AALFunction value : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mCurAALMode:I

    invoke-static {p1, v0, v3}, Lcom/android/server/HeapdumpWatcher$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)V

    if-eqz v1, :cond_6

    const-string/jumbo p1, "Outdoor visibility support!"

    invoke-static {v3, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->checkBrightnessModeAndRunDRE()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mUseScreenStatusAsyncHandle:Z

    invoke-virtual {p0}, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->startScreenStatusReceiver()V

    sget-object p1, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->SCREEN_BRIGHTNESS_MODE_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->startSettingObserver(Landroid/net/Uri;)V

    :cond_6
    if-eqz v2, :cond_7

    const-string/jumbo p1, "vivid+ support!"

    invoke-static {v3, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->checkScreenModeAndSetPictureMode()V

    sget-object p1, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->SCREEN_MODE_SETTING_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->startSettingObserver(Landroid/net/Uri;)V

    :cond_7
    iget-boolean p1, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->DEBUG:Z

    if-eqz p1, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BrightnessModeAuto : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mIsBrightnessModeAuto:Z

    invoke-static {v3, p1, p0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/StringBuilder;Z)V

    :cond_8
    return-void
.end method

.method private checkBrightnessModeAndRunDRE()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mBrightnessModeLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mContentResolver:Landroid/content/ContentResolver;

    invoke-virtual {p0, v1}, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->isBrightnessModeAuto(Landroid/content/ContentResolver;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mIsBrightnessModeAuto:Z

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->enableDRE()V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->disableDRE()V

    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private checkScreenModeAndSetPictureMode()V
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->getScreenModeSetting()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->handleScreenModeChanged(I)V

    return-void
.end method

.method private disableDRE()V
    .locals 2

    const-string/jumbo v0, "SemDisplayQualityMtk"

    const-string v1, "DRE off"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/android/displayquality/PictureQualityHelper;->setPQAALFunctionProperty(I)V

    :cond_0
    return-void
.end method

.method private enableDRE()V
    .locals 2

    const-string/jumbo v0, "SemDisplayQualityMtk"

    const-string v1, "DRE on"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;

    if-eqz p0, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/samsung/android/displayquality/PictureQualityHelper;->setPQAALFunctionProperty(I)V

    :cond_0
    return-void
.end method

.method private isDRESupport()Z
    .locals 4

    const-string/jumbo p0, "ro.vendor.mtk_aal_support"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "ro.vendor.mtk_aal_support support:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "SemDisplayQualityMtk"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string/jumbo p0, "ro.vendor.mtk_pq_support"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ro.vendor.mtk_pq_support ver:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method


# virtual methods
.method public enhanceOutdoorVisibilityByLux(I)V
    .locals 1

    iget-boolean p0, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string/jumbo p0, "SemDisplayQualityMtk"

    const-string/jumbo v0, "Lux "

    invoke-static {p1, v0, p0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public handleAutoBrightnessModeOff()V
    .locals 2

    const-string/jumbo v0, "SemDisplayQualityMtk"

    const-string v1, "AutoBrightness Off"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->disableDRE()V

    return-void
.end method

.method public handleAutoBrightnessModeOn()V
    .locals 2

    const-string/jumbo v0, "SemDisplayQualityMtk"

    const-string v1, "AutoBrightness On"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->enableDRE()V

    return-void
.end method

.method public handleScreenModeChanged(I)V
    .locals 2

    const-string/jumbo v0, "SemDisplayQualityMtk"

    const-string/jumbo v1, "screen mode is "

    invoke-static {p1, v1, v0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/samsung/android/displayquality/PictureQualityHelper;->setPQSetPictureMode(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Lcom/samsung/android/displayquality/SemDisplayQuality;->mPQHelper:Lcom/samsung/android/displayquality/PictureQualityHelper;

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/samsung/android/displayquality/PictureQualityHelper;->setPQSetPictureMode(I)V

    :cond_1
    return-void
.end method

.method public handleScreenOff()V
    .locals 0

    return-void
.end method

.method public handleScreenOffAsync()V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->disableDRE()V

    return-void
.end method

.method public handleScreenOn()V
    .locals 0

    return-void
.end method

.method public handleScreenOnAsync()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mBrightnessModeLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/samsung/android/displayquality/SemDisplayQualityAP;->mIsBrightnessModeAuto:Z

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/samsung/android/displayquality/SemDisplayQuality;->enableDRE()V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
