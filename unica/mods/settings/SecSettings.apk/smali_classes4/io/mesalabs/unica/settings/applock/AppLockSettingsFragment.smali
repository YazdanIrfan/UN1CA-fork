.class public Lio/mesalabs/unica/settings/applock/AppLockSettingsFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "AppLockSettingsFragment.java"


# static fields
.field public static final SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 8
    new-instance v0, Lcom/android/settings/search/BaseSearchIndexProvider;

    .line 9
    const-string v1, "xml"

    const-string v2, "unica_applock_settings"

    invoke-static {v1, v2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/android/settings/search/BaseSearchIndexProvider;-><init>(I)V

    sput-object v0, Lio/mesalabs/unica/settings/applock/AppLockSettingsFragment;->SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;

    .line 8
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method


# virtual methods
.method protected getLogTag()Ljava/lang/String;
    .registers 2

    .line 13
    const-string v0, "AppLockSettingsFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 18
    const/16 v0, 0x2e8

    return v0
.end method

.method protected getPreferenceScreenResId()I
    .registers 3

    .line 23
    const-string v0, "xml"

    const-string v1, "unica_applock_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method
