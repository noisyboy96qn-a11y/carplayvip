.class Landroid/support/car/hardware/CarSensorsProxy$4;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorsProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/support/car/hardware/CarSensorsProxy;


# direct methods
.method constructor <init>(Landroid/support/car/hardware/CarSensorsProxy;)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$4;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-string v0, "CarSensorsProxy"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected msg dispatched. msg: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    :cond_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy$4;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy$4;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v2}, Landroid/support/car/hardware/CarSensorsProxy;->access$1200(Landroid/support/car/hardware/CarSensorsProxy;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/support/car/hardware/CarSensorEvent;

    if-eqz p1, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy$4;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v2}, Landroid/support/car/hardware/CarSensorsProxy;->access$1300(Landroid/support/car/hardware/CarSensorsProxy;)Landroid/support/car/hardware/CarSensorManager;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;->onSensorChanged(Landroid/support/car/hardware/CarSensorManager;Landroid/support/car/hardware/CarSensorEvent;)V

    goto :goto_0

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
