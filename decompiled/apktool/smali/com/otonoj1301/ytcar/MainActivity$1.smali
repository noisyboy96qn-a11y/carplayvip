.class Lcom/otonoj1301/ytcar/MainActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MainActivity;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$1;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 155
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$1;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$mupdateGreeting(Lcom/otonoj1301/ytcar/MainActivity;)V

    return-void
.end method
