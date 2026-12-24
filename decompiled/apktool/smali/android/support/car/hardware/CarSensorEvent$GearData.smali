.class public Landroid/support/car/hardware/CarSensorEvent$GearData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GearData"
.end annotation


# instance fields
.field public final gear:I

.field public final timestamp:J


# direct methods
.method public constructor <init>(JI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$GearData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$GearData;->gear:I

    return-void
.end method
