.class public Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GyroscopeData"
.end annotation


# instance fields
.field public final timestamp:J

.field public final x:F

.field public final y:F

.field public final z:F


# direct methods
.method public constructor <init>(JFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;->x:F

    iput p4, p0, Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;->y:F

    iput p5, p0, Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;->z:F

    return-void
.end method
