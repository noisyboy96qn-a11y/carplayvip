.class public Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GpsSatelliteData"
.end annotation


# instance fields
.field public final azimuth:[F

.field public final elevation:[F

.field public final numberInUse:I

.field public final numberInView:I

.field public final prn:[I

.field public final snr:[F

.field public final timestamp:J

.field public final usedInFix:[Z


# direct methods
.method public constructor <init>(JII[Z[I[F[F[F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->timestamp:J

    iput p3, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->numberInUse:I

    iput p4, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->numberInView:I

    iput-object p5, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->usedInFix:[Z

    iput-object p6, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->prn:[I

    iput-object p7, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->snr:[F

    iput-object p8, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->azimuth:[F

    iput-object p9, p0, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;->elevation:[F

    return-void
.end method
