.class Landroid/support/car/hardware/CarSensorsProxy$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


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

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$2;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 3

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy$2;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy$2;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v1, p1}, Landroid/support/car/hardware/CarSensorsProxy;->access$402(Landroid/support/car/hardware/CarSensorsProxy;Landroid/location/Location;)Landroid/location/Location;

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$2;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Landroid/support/car/hardware/CarSensorsProxy;->access$502(Landroid/support/car/hardware/CarSensorsProxy;J)J

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy$2;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    const/16 p1, 0xa

    invoke-static {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->access$300(Landroid/support/car/hardware/CarSensorsProxy;I)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
