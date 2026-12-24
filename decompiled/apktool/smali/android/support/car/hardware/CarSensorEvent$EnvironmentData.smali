.class public Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EnvironmentData"
.end annotation


# instance fields
.field public final pressure:F

.field public final temperature:F

.field public final timestamp:J


# direct methods
.method public constructor <init>(JFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;->temperature:F

    iput p4, p0, Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;->pressure:F

    return-void
.end method
