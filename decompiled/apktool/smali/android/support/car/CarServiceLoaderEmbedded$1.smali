.class Landroid/support/car/CarServiceLoaderEmbedded$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/CarServiceLoaderEmbedded;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/support/car/CarServiceLoaderEmbedded;


# direct methods
.method constructor <init>(Landroid/support/car/CarServiceLoaderEmbedded;)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/CarServiceLoaderEmbedded$1;->this$0:Landroid/support/car/CarServiceLoaderEmbedded;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoaderEmbedded$1;->this$0:Landroid/support/car/CarServiceLoaderEmbedded;

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoaderEmbedded;->getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;->onConnected()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoaderEmbedded$1;->this$0:Landroid/support/car/CarServiceLoaderEmbedded;

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoaderEmbedded;->getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;->onDisconnected()V

    return-void
.end method
