.class public Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CarSpeedData"
.end annotation


# instance fields
.field public final carSpeed:F

.field public final timestamp:J


# direct methods
.method public constructor <init>(JF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;->carSpeed:F

    return-void
.end method
