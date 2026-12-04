.class Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$1;
.super Ljava/lang/Object;
.source "AppLockAppsFragment.java"

# interfaces
.implements Landroidx/picker/widget/AppPickerState$OnStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$1;->this$0:Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateAllChanged(Z)V
    .registers 2

    .line 78
    return-void
.end method

.method public onStateChanged(Landroidx/picker/model/AppInfo;Z)V
    .registers 4

    .line 82
    if-eqz p1, :cond_21

    iget-object v0, p1, Landroidx/picker/model/AppInfo;->packageName:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_21

    .line 85
    :cond_7
    if-eqz p2, :cond_15

    .line 86
    iget-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$1;->this$0:Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;

    invoke-static {p2}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->-$$Nest$fgetmContext(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)Landroid/content/Context;

    move-result-object p2

    iget-object p1, p1, Landroidx/picker/model/AppInfo;->packageName:Ljava/lang/String;

    invoke-static {p2, p1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->addLockedPackage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_20

    .line 88
    :cond_15
    iget-object p2, p0, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment$1;->this$0:Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;

    invoke-static {p2}, Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;->-$$Nest$fgetmContext(Lio/mesalabs/unica/settings/applock/AppLockAppsFragment;)Landroid/content/Context;

    move-result-object p2

    iget-object p1, p1, Landroidx/picker/model/AppInfo;->packageName:Ljava/lang/String;

    invoke-static {p2, p1}, Lio/mesalabs/unica/settings/applock/AppLockUtils;->removeLockedPackage(Landroid/content/Context;Ljava/lang/String;)V

    .line 90
    :goto_20
    return-void

    .line 83
    :cond_21
    :goto_21
    return-void
.end method
