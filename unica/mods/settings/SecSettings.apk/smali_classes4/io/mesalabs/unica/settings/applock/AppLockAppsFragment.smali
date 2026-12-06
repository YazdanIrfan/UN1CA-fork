.class public Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "AppLockAppsFragment.java"


# instance fields
.field private mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

.field private mContext:Landroid/content/Context;

.field private mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;


# direct methods
.method public static synthetic $r8$lambda$0FpbNOnzUVsCSRSa5k9hVQtpSyE(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->lambda$onResume$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$JgAX0C4Rpvsr8KZx_r7FLPmmFoQ(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->lambda$onResume$0(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private synthetic lambda$onResume$0(Ljava/util/List;)V
    .registers 3

    .line 134
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    if-eqz v0, :cond_9

    .line 135
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/SeslAppPickerListView;->submitList(Ljava/util/List;)V

    .line 137
    :cond_9
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    if-eqz p1, :cond_13

    .line 138
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/settings/widget/LoadingViewController;->showContent(Z)V

    .line 140
    :cond_13
    return-void
.end method

.method private synthetic lambda$onResume$1()V
    .registers 9

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 108
    :try_start_5
    iget-object v1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->getLockedPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    .line 109
    iget-object v2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 110
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v3

    .line 111
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/PackageInfo;

    .line 112
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 113
    if-nez v4, :cond_2b

    .line 114
    goto :goto_1a

    .line 116
    :cond_2b
    iget-object v5, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 117
    invoke-static {v5}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isProtectedPackage(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_34

    .line 118
    goto :goto_1a

    .line 120
    :cond_34
    invoke-virtual {v2, v5}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    if-nez v6, :cond_3b

    .line 121
    goto :goto_1a

    .line 123
    :cond_3b
    sget-object v6, Landroidx/picker/model/AppInfo;->Companion:Landroidx/picker/model/AppInfo$Companion;

    iget v6, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    const-string v7, ""

    invoke-static {v6, v5, v7}, Landroidx/picker/model/AppInfo$Companion;->obtain(ILjava/lang/String;Ljava/lang/String;)Landroidx/picker/model/AppInfo;

    move-result-object v6

    .line 124
    new-instance v7, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    invoke-direct {v7, v6}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;-><init>(Landroidx/picker/model/AppInfo;)V

    .line 125
    invoke-virtual {v4, v2}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    move-result-object v6

    .line 126
    invoke-virtual {v4, v2}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    move-result-object v4

    .line 127
    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setSelected(Z)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    move-result-object v4

    .line 128
    invoke-virtual {v4}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->build()Landroidx/picker/model/AppInfoData;

    move-result-object v4

    .line 129
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6d
    .catchall {:try_start_5 .. :try_end_6d} :catchall_6f

    .line 130
    goto :goto_1a

    .line 132
    :cond_6e
    goto :goto_70

    .line 131
    :catchall_6f
    move-exception v1

    .line 133
    :goto_70
    invoke-static {}, Lcom/android/settingslib/utils/ThreadUtils;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$$ExternalSyntheticLambda1;-><init>(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 141
    return-void
.end method


# virtual methods
.method public getMetricsCategory()I
    .registers 2

    .line 36
    const/16 v0, 0x2e8

    return v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .registers 2

    .line 41
    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onAttach(Landroid/content/Context;)V

    .line 42
    iput-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    .line 43
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .line 47
    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 48
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    if-eqz p1, :cond_18

    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_18

    .line 49
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/settings/Utils;->getListHorizontalPadding(Landroid/content/Context;Landroidx/core/graphics/Insets;)I

    move-result p1

    .line 50
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p1, v1}, Landroidx/picker/widget/SeslAppPickerListView;->setPadding(IIII)V

    .line 52
    :cond_18
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 8

    .line 56
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/SettingsPreferenceFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p3

    .line 58
    const-string v0, "recycler_view"

    const-string v1, "id"

    invoke-static {v1, v0}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    .line 59
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 61
    nop

    .line 62
    const-string v0, "layout"

    const-string v2, "camera_flash_notification_app_picker"

    invoke-static {v0, v2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 61
    const/4 v2, 0x0

    invoke-virtual {p1, v0, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 65
    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 67
    const p2, 0x102003f

    invoke-virtual {p3, p2}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 68
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 70
    const-string p2, "app_picker_view"

    invoke-static {v1, p2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/picker/widget/SeslAppPickerListView;

    iput-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    .line 71
    iget-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/android/settings/Utils;->getListHorizontalPadding(Landroid/content/Context;Landroidx/core/graphics/Insets;)I

    move-result p2

    .line 72
    iget-object v3, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    invoke-virtual {v3, p2, v2, p2, v2}, Landroidx/picker/widget/SeslAppPickerListView;->setPadding(IIII)V

    .line 73
    iget-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    invoke-virtual {p2, v0}, Landroidx/picker/widget/SeslAppPickerListView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 74
    iget-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Landroidx/picker/widget/SeslAppPickerListView;->setAppListOrder(I)V

    .line 75
    iget-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    new-instance v2, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$1;

    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$1;-><init>(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)V

    iput-object v2, p2, Landroidx/picker/widget/SeslAppPickerListView;->mOnStateChangeListener:Landroidx/picker/widget/AppPickerState$OnStateChangeListener;

    .line 93
    const-string p2, "loading_container"

    invoke-static {v1, p2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object p2

    .line 94
    new-instance v1, Lcom/android/settings/widget/LoadingViewController;

    invoke-direct {v1, p2, p1, v0}, Lcom/android/settings/widget/LoadingViewController;-><init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    iput-object v1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    .line 96
    return-object p3
.end method

.method public onResume()V
    .registers 3

    .line 101
    invoke-super {p0}, Lcom/android/settings/SettingsPreferenceFragment;->onResume()V

    .line 102
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    if-eqz v0, :cond_d

    .line 103
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1}, Lcom/android/settings/widget/LoadingViewController;->handleLoadingContainer(ZZZ)V

    .line 105
    :cond_d
    new-instance v0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$$ExternalSyntheticLambda0;-><init>(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)V

    invoke-static {v0}, Lcom/android/settingslib/utils/ThreadUtils;->postOnBackgroundThread(Ljava/lang/Runnable;)Lcom/google/common/util/concurrent/ListenableFuture;

    .line 142
    return-void
.end method
