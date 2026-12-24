.class public Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CarWheelTickDistanceData"
.end annotation


# instance fields
.field public final frontLeftWheelDistanceMm:J

.field public final frontRightWheelDistanceMm:J

.field public final rearLeftWheelDistanceMm:J

.field public final rearRightWheelDistanceMm:J

.field public final sensorResetCount:J

.field public final timestamp:J


# direct methods
.method public constructor <init>(JJJJJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->timestamp:J

    iput-wide p3, p0, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->sensorResetCount:J

    iput-wide p5, p0, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->frontLeftWheelDistanceMm:J

    iput-wide p7, p0, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->frontRightWheelDistanceMm:J

    iput-wide p9, p0, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->rearRightWheelDistanceMm:J

    iput-wide p11, p0, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->rearLeftWheelDistanceMm:J

    return-void
.end method
