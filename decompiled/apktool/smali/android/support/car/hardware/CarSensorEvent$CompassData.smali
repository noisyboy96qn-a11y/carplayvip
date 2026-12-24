.class public Landroid/support/car/hardware/CarSensorEvent$CompassData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CompassData"
.end annotation


# instance fields
.field public final bearing:F

.field public final pitch:F

.field public final roll:F

.field public final timestamp:J


# direct methods
.method public constructor <init>(JFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$CompassData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$CompassData;->bearing:F

    iput p4, p0, Landroid/support/car/hardware/CarSensorEvent$CompassData;->pitch:F

    iput p5, p0, Landroid/support/car/hardware/CarSensorEvent$CompassData;->roll:F

    return-void
.end method
