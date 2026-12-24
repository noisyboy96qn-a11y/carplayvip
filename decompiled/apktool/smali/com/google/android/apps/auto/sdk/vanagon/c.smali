.class final Lcom/google/android/apps/auto/sdk/vanagon/c;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/vanagon/c;->a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    iget-object p2, p0, Lcom/google/android/apps/auto/sdk/vanagon/c;->a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

    invoke-static {p2}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->isAndroidAutoRunning(Landroid/content/Context;)Z

    move-result p1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/c;->a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;->onEnterPhoneMode()V

    return-void

    :cond_0
    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;->onExitPhoneMode()V

    :cond_1
    return-void
.end method
