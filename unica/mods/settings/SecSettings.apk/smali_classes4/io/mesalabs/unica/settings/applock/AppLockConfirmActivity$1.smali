.class Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity$1;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "AppLockConfirmActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->showBiometricPrompt(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;)V
    .registers 2

    .line 99
    iput-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity$1;->this$0:Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .registers 3

    .line 107
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity$1;->this$0:Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->finish()V

    .line 108
    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .registers 2

    .line 102
    iget-object p1, p0, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity$1;->this$0:Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;

    invoke-static {p1}, Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;->-$$Nest$mproceedAfterUnlock(Lio/mesalabs/unica/settings/applock/AppLockConfirmActivity;)V

    .line 103
    return-void
.end method
