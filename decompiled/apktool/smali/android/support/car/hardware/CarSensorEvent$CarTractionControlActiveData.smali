.class public Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CarTractionControlActiveData"
.end annotation


# instance fields
.field public final timestamp:J

.field public final tractionControlIsActive:Z


# direct methods
.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;->timestamp:J

    iput-boolean p3, p0, Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;->tractionControlIsActive:Z

    return-void
.end method
