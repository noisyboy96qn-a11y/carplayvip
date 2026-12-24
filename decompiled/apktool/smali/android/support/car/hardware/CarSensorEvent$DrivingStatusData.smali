.class public Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DrivingStatusData"
.end annotation


# instance fields
.field public final status:I

.field public final timestamp:J


# direct methods
.method public constructor <init>(JI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    return-void
.end method


# virtual methods
.method public isConfigurationRestricted()Z
    .locals 1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    const/16 v0, 0x8

    and-int/2addr p0, v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFullyRestricted()Z
    .locals 1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    const/16 v0, 0x1f

    and-int/2addr p0, v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isKeyboardRestricted()Z
    .locals 1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    const/4 v0, 0x2

    and-int/2addr p0, v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isMessageLengthRestricted()Z
    .locals 1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    const/16 v0, 0x10

    and-int/2addr p0, v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isVideoRestricted()Z
    .locals 1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-ne v0, p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isVoiceRestricted()Z
    .locals 1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    const/4 v0, 0x4

    and-int/2addr p0, v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
