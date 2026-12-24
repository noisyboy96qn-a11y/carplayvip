.class Landroid/support/car/hardware/CarSensorsProxy$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/hardware/SensorEventListener;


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

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 7

    const-string v0, "Unexpected sensor event type: "

    iget-object v1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    move-result v1

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    monitor-enter v2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v1, v5, :cond_2

    const/4 v6, 0x2

    if-eq v1, v6, :cond_1

    const/4 v5, 0x4

    if-eq v1, v5, :cond_0

    :try_start_0
    const-string p0, "CarSensorsProxy"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    monitor-exit v2

    return-void

    :cond_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v0}, Landroid/support/car/hardware/CarSensorsProxy;->access$600(Landroid/support/car/hardware/CarSensorsProxy;)[F

    move-result-object v0

    invoke-static {p1, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Landroid/support/car/hardware/CarSensorsProxy;->access$702(Landroid/support/car/hardware/CarSensorsProxy;J)J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    const/16 p1, 0x12

    invoke-static {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->access$300(Landroid/support/car/hardware/CarSensorsProxy;I)V

    goto :goto_0

    :cond_1
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v0}, Landroid/support/car/hardware/CarSensorsProxy;->access$800(Landroid/support/car/hardware/CarSensorsProxy;)[F

    move-result-object v0

    invoke-static {p1, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Landroid/support/car/hardware/CarSensorsProxy;->access$902(Landroid/support/car/hardware/CarSensorsProxy;J)J

    :goto_1
    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {p0, v5}, Landroid/support/car/hardware/CarSensorsProxy;->access$300(Landroid/support/car/hardware/CarSensorsProxy;I)V

    goto :goto_0

    :cond_2
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {v0}, Landroid/support/car/hardware/CarSensorsProxy;->access$1000(Landroid/support/car/hardware/CarSensorsProxy;)[F

    move-result-object v0

    invoke-static {p1, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Landroid/support/car/hardware/CarSensorsProxy;->access$1102(Landroid/support/car/hardware/CarSensorsProxy;J)J

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy$3;->this$0:Landroid/support/car/hardware/CarSensorsProxy;

    const/16 v0, 0xe

    invoke-static {p1, v0}, Landroid/support/car/hardware/CarSensorsProxy;->access$300(Landroid/support/car/hardware/CarSensorsProxy;I)V

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
