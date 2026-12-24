.class Landroid/support/car/Car$1;
.super Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/Car;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/support/car/Car;


# direct methods
.method constructor <init>(Landroid/support/car/Car;)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-direct {p0}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 3

    iget-object v0, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/support/car/Car;->access$002(Landroid/support/car/Car;I)I

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-static {v0}, Landroid/support/car/Car;->access$100(Landroid/support/car/Car;)Landroid/support/car/CarConnectionCallback;

    move-result-object v0

    iget-object p0, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-virtual {v0, p0}, Landroid/support/car/CarConnectionCallback;->onConnected(Landroid/support/car/Car;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onDisconnected()V
    .locals 3

    iget-object v0, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-static {v1}, Landroid/support/car/Car;->access$000(Landroid/support/car/Car;)I

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-static {v1}, Landroid/support/car/Car;->access$200(Landroid/support/car/Car;)V

    iget-object v1, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/support/car/Car;->access$002(Landroid/support/car/Car;I)I

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-static {v0}, Landroid/support/car/Car;->access$100(Landroid/support/car/Car;)Landroid/support/car/CarConnectionCallback;

    move-result-object v0

    iget-object p0, p0, Landroid/support/car/Car$1;->this$0:Landroid/support/car/Car;

    invoke-virtual {v0, p0}, Landroid/support/car/CarConnectionCallback;->onDisconnected(Landroid/support/car/Car;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
