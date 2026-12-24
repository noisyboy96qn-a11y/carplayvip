.class public Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FuelLevelData"
.end annotation


# instance fields
.field public final level:I

.field public final lowFuelWarning:Z

.field public final range:F

.field public final timestamp:J


# direct methods
.method public constructor <init>(JIFZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;->level:I

    iput p4, p0, Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;->range:F

    iput-boolean p5, p0, Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;->lowFuelWarning:Z

    return-void
.end method
