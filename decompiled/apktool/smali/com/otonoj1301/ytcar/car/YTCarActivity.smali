.class public final Lcom/otonoj1301/ytcar/car/YTCarActivity;
.super Lcom/google/android/apps/auto/sdk/CarActivity;
.source "YTCarActivity.java"

# interfaces
.implements Lcom/otonoj1301/ytcar/ui/UiHost;


# instance fields
.field private activations:Lcom/otonoj1301/ytcar/account/ActivationClient;

.field private destroyed:Z

.field private receiverRegistered:Z

.field private screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field private voicePermissionGranted:Ljava/lang/Runnable;

.field private final voicePermissionReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetvoicePermissionGranted(Lcom/otonoj1301/ytcar/car/YTCarActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionGranted:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputvoicePermissionGranted(Lcom/otonoj1301/ytcar/car/YTCarActivity;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionGranted:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;-><init>()V

    .line 33
    new-instance v0, Lcom/otonoj1301/ytcar/car/YTCarActivity$1;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity$1;-><init>(Lcom/otonoj1301/ytcar/car/YTCarActivity;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private blockExpiredAccess()V
    .locals 2

    .line 109
    sget v0, Lcom/otonoj1301/ytcar/R$string;->account_access_denied_car:I

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 110
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onBackPressed()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Lcom/otonoj1301/ytcar/account/AccountStore;Lcom/otonoj1301/ytcar/account/AccountStore$Session;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 2

    .line 59
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object v0

    sget-object v1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->AUTHORIZED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    if-eq v0, v1, :cond_3

    .line 61
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/account/AccountStore;->invalidate()V

    .line 62
    sget-object p1, Lcom/otonoj1301/ytcar/car/YTCarActivity$2;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object p2

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_2

    const/4 p3, 0x2

    if-eq p1, p3, :cond_1

    const/4 p3, 0x3

    if-eq p1, p3, :cond_1

    .line 65
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_network_error:I

    goto :goto_0

    .line 64
    :cond_1
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_not_found:I

    goto :goto_0

    .line 63
    :cond_2
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_activation_limit_reached:I

    .line 67
    :goto_0
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 68
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onBackPressed()V

    return-void

    .line 71
    :cond_3
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lcom/otonoj1301/ytcar/account/DeviceIdentity;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations()I

    move-result p3

    .line 71
    invoke-virtual {p1, p2, v0, p3}, Lcom/otonoj1301/ytcar/account/AccountStore;->saveActivation(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 73
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->startCarUi()V

    return-void
.end method

.method private startCarUi()V
    .locals 3

    const/4 v0, -0x1

    .line 78
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->setIgnoreConfigChanges(I)V

    .line 79
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->getCarUiController()Lcom/google/android/apps/auto/sdk/CarUiController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/CarUiController;->getStatusBarController()Lcom/google/android/apps/auto/sdk/StatusBarController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideAppHeader()V

    .line 80
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->getCarUiController()Lcom/google/android/apps/auto/sdk/CarUiController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/CarUiController;->getMenuController()Lcom/google/android/apps/auto/sdk/MenuController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/MenuController;->hideMenuButton()V

    .line 81
    new-instance v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;-><init>(Lcom/otonoj1301/ytcar/ui/UiHost;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    .line 82
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->view()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->setContentView(Landroid/view/View;)V

    .line 83
    invoke-static {p0}, Lcom/otonoj1301/ytcar/car/CarViewRouter;->register(Lcom/otonoj1301/ytcar/car/YTCarActivity;)V

    .line 84
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.otonoj1301.ytcar.VOICE_PERMISSION_GRANTED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-static {p0, v0, v1, v2}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 87
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->receiverRegistered:Z

    return-void
.end method


# virtual methods
.method public context()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method public createEditor()Landroid/widget/EditText;
    .locals 1

    .line 124
    new-instance v0, Lcom/otonoj1301/ytcar/car/CarTextInput;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/car/CarTextInput;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public isCar()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onBackPressed()V
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->back()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onBackPressed()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 43
    sget v0, Lcom/otonoj1301/ytcar/R$style;->Theme_YTCar:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->setTheme(I)V

    .line 44
    invoke-super {p0, p1}, Lcom/google/android/apps/auto/sdk/CarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    new-instance p1, Lcom/otonoj1301/ytcar/account/AccountStore;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/account/AccountStore;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/TermsAcceptance;->accepted(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 53
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->startCarUi()V

    return-void

    .line 48
    :cond_0
    sget p1, Lcom/otonoj1301/ytcar/R$string;->phone_required:I

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 49
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onBackPressed()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x1

    .line 100
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->destroyed:Z

    .line 101
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->activations:Lcom/otonoj1301/ytcar/account/ActivationClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/ActivationClient;->close()V

    .line 102
    :cond_0
    invoke-static {p0}, Lcom/otonoj1301/ytcar/car/CarViewRouter;->unregister(Lcom/otonoj1301/ytcar/car/YTCarActivity;)V

    .line 103
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->receiverRegistered:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 104
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroy()V

    .line 105
    :cond_2
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->handleMediaKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 120
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/google/android/apps/auto/sdk/CarActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->handleMediaKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 115
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->back()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 116
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/google/android/apps/auto/sdk/CarActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pause()V

    :cond_0
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 90
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivity;->onResume()V

    .line 96
    iget-object p0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resume()V

    :cond_0
    return-void
.end method

.method public requestVoicePermission(Ljava/lang/Runnable;)V
    .locals 2

    .line 129
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 131
    :cond_0
    iput-object p1, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionGranted:Ljava/lang/Runnable;

    .line 132
    sget p1, Lcom/otonoj1301/ytcar/R$string;->mic_permission_request:I

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 134
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/otonoj1301/ytcar/MainActivity;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.otonoj1301.ytcar.REQUEST_VOICE_PERMISSION"

    .line 135
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    const/high16 v1, 0x30020000

    .line 136
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 134
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p1, 0x0

    .line 139
    iput-object p1, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;->voicePermissionGranted:Ljava/lang/Runnable;

    .line 140
    sget p1, Lcom/otonoj1301/ytcar/R$string;->mic_permission:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public startInput(Landroid/widget/EditText;)V
    .locals 0

    .line 125
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->a()Lcom/google/android/gms/car/input/InputManager;

    move-result-object p0

    check-cast p1, Lcom/otonoj1301/ytcar/car/CarTextInput;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/input/InputManager;->startInput(Lcom/google/android/gms/car/input/CarEditable;)V

    return-void
.end method

.method public stopInput()V
    .locals 1

    .line 126
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->a()Lcom/google/android/gms/car/input/InputManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/car/input/InputManager;->isInputActive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->a()Lcom/google/android/gms/car/input/InputManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/gms/car/input/InputManager;->stopInput()V

    :cond_0
    return-void
.end method

.method public window()Landroid/view/Window;
    .locals 0

    .line 123
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->c()Landroid/view/Window;

    move-result-object p0

    return-object p0
.end method
