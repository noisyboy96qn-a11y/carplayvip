.class Landroid/support/car/hardware/CarSensorsProxy$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/GpsStatus$Listener;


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

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$1;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGpsStatusChanged(I)V
    .locals 3

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$1;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy$1;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v0}, Landroid/support/car/hardware/CarSensorsProxy;->access$100(Landroid/support/car/hardware/CarSensorsProxy;)Landroid/location/LocationManager;

    move-result-object v1

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy$1;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v2}, Landroid/support/car/hardware/CarSensorsProxy;->access$000(Landroid/support/car/hardware/CarSensorsProxy;)Landroid/location/GpsStatus;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getGpsStatus(Landroid/location/GpsStatus;)Landroid/location/GpsStatus;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/support/car/hardware/CarSensorsProxy;->access$002(Landroid/support/car/hardware/CarSensorsProxy;Landroid/location/GpsStatus;)Landroid/location/GpsStatus;

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy$1;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/support/car/hardware/CarSensorsProxy;->access$202(Landroid/support/car/hardware/CarSensorsProxy;J)J

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy$1;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    const/16 p1, 0x11

    invoke-static {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->access$300(Landroid/support/car/hardware/CarSensorsProxy;I)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_0
    return-void
.end method
