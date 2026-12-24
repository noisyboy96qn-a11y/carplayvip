.class Lcom/otonoj1301/ytcar/car/YTCarActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "YTCarActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/car/YTCarActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/car/YTCarActivity;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/car/YTCarActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity$1;->this$0:Lcom/otonoj1301/ytcar/car/YTCarActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 35
    const-string p1, "com.otonoj1301.ytcar.VOICE_PERMISSION_GRANTED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity$1;->this$0:Lcom/otonoj1301/ytcar/car/YTCarActivity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->-$$Nest$fgetvoicePermissionGranted(Lcom/otonoj1301/ytcar/car/YTCarActivity;)Ljava/lang/Runnable;

    move-result-object p1

    .line 37
    iget-object p2, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity$1;->this$0:Lcom/otonoj1301/ytcar/car/YTCarActivity;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->-$$Nest$fputvoicePermissionGranted(Lcom/otonoj1301/ytcar/car/YTCarActivity;Ljava/lang/Runnable;)V

    if-eqz p1, :cond_1

    .line 38
    iget-object p0, p0, Lcom/otonoj1301/ytcar/car/YTCarActivity$1;->this$0:Lcom/otonoj1301/ytcar/car/YTCarActivity;

    const-string p2, "android.permission.RECORD_AUDIO"

    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1

    .line 39
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method
