.class public Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;
.super Landroid/app/Activity;
.source "AppLockConfirmActivity.java"


# static fields
.field public static final EXTRA_PACKAGE_NAME:Ljava/lang/String; = "unica_applock_pkg"

.field public static final EXTRA_TARGET_INTENT:Ljava/lang/String; = "unica_applock_intent"

.field public static final EXTRA_TASK_ID:Ljava/lang/String; = "unica_applock_task_id"


# instance fields
.field private mCancellationSignal:Landroid/os/CancellationSignal;

.field private mPackageName:Ljava/lang/String;

.field private mTargetIntent:Landroid/content/Intent;

.field private mTaskId:I


# direct methods
.method static bridge synthetic -$$Nest$mproceedAfterUnlock(Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->proceedAfterUnlock()V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 25
    const/4 v0, -0x1

    iput v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mTaskId:I

    return-void
.end method

.method private proceedAfterUnlock()V
    .registers 5

    .line 116
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->markPackageUnlocked(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    :try_start_5
    iget v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mTaskId:I

    if-lez v0, :cond_14

    .line 119
    invoke-static {}, Landroid/app/ActivityTaskManager;->getService()Landroid/app/IActivityTaskManager;

    move-result-object v0

    iget v1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mTaskId:I

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/app/IActivityTaskManager;->startActivityFromRecents(ILandroid/os/Bundle;)I

    goto :goto_27

    .line 120
    :cond_14
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mTargetIntent:Landroid/content/Intent;

    if-eqz v0, :cond_27

    .line 121
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 122
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 123
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 125
    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v2

    const/high16 v3, 0x10000000

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 127
    invoke-virtual {v0}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)Landroid/content/Intent;

    .line 128
    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_skip_cats

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_cat_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_skip_cats

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_cat_loop

    :cond_skip_cats
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_28

    :try_start_extras
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_skip_extras

    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;
    :try_end_extras
    .catchall {:try_start_extras .. :try_end_extras} :catch_extras

    goto :goto_skip_extras

    :catch_extras
    move-exception v2

    :goto_skip_extras
    :cond_skip_extras
    :try_start_launch
    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_launch
    .catchall {:try_start_launch .. :try_end_launch} :catchall_28

    .line 129
    :cond_27
    :goto_27
    goto :goto_29

    .line 130
    :catchall_28
    move-exception v0

    const-string v1, "UnicaAppLock"

    const-string v2, "proceedAfterUnlock error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    :goto_29
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->finish()V

    .line 132
    return-void
.end method

.method private showBiometricPrompt(Ljava/lang/String;)V
    .registers 5

    .line 90
    :try_start_0
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 91
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unlock "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 92
    invoke-virtual {v0, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p1

    const-string v0, "Verify your identity to continue"

    .line 93
    invoke-virtual {p1, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p1

    .line 94
    const v0, 0x800f

    invoke-virtual {p1, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object p1

    .line 99
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity$1;

    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity$1;-><init>(Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;)V

    invoke-virtual {p1, v0, v1, v2}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
    :try_end_42
    .catchall {:try_start_0 .. :try_end_42} :catchall_43

    .line 112
    goto :goto_47

    .line 110
    :catchall_43
    move-exception p1

    .line 111
    invoke-direct {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->proceedAfterUnlock()V

    .line 113
    :goto_47
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 9

    .line 29
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->requestWindowFeature(I)Z

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 33
    if-nez p1, :cond_d

    .line 34
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->finish()V

    .line 35
    return-void

    .line 37
    :cond_d
    const-string v0, "unica_applock_pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    .line 38
    const-string v0, "unica_applock_intent"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    iput-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mTargetIntent:Landroid/content/Intent;

    .line 39
    const-string v0, "unica_applock_task_id"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mTaskId:I

    .line 41
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    if-eqz p1, :cond_d1

    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_d1

    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    invoke-static {p1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isProtectedPackage(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3e

    goto/16 :goto_d1

    .line 46
    :cond_3e
    invoke-static {p0}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->isDeviceSecure(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_48

    .line 47
    invoke-direct {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->proceedAfterUnlock()V

    .line 48
    return-void

    .line 51
    :cond_48
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    .line 52
    nop

    .line 54
    :try_start_4b
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mPackageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 56
    invoke-virtual {v1, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 57
    invoke-virtual {v1, v0}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_62
    .catchall {:try_start_4b .. :try_end_62} :catchall_63

    .line 59
    goto :goto_65

    .line 58
    :catchall_63
    move-exception v0

    const/4 v0, 0x0

    .line 61
    :goto_65
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 64
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x42000000    # 32.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 65
    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 67
    if-eqz v0, :cond_b7

    .line 68
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42900000    # 72.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 70
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 71
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v4, v6

    float-to-int v4, v4

    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 72
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 74
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    :cond_b7
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 80
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 81
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    invoke-virtual {p0, v1}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->setContentView(Landroid/view/View;)V

    .line 85
    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->showBiometricPrompt(Ljava/lang/String;)V

    .line 86
    return-void

    .line 42
    :cond_d1
    :goto_d1
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->finish()V

    .line 43
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 132
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 133
    iget-object v0, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 135
    :cond_11
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 136
    return-void
.end method
