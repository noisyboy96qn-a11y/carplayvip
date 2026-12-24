.class Landroid/support/car/hardware/CarSensorsProxy;
.super Ljava/lang/Object;


# static fields
.field private static final MSG_SENSORT_EVENT:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CarSensorsProxy"


# instance fields
.field private final mAccelerometerSensor:Landroid/hardware/Sensor;

.field private final mCarSensorManager:Landroid/support/car/hardware/CarSensorManager;

.field private final mGpsStatusListener:Landroid/location/GpsStatus$Listener;

.field private final mGyroscopeSensor:Landroid/hardware/Sensor;

.field private final mHandler:Landroid/os/Handler;

.field private mI:[F

.field private mLastAccelerometerData:[F

.field private mLastAccelerometerDataTime:J

.field private mLastGpsStatus:Landroid/location/GpsStatus;

.field private mLastGpsStatusTime:J

.field private mLastGyroscopeData:[F

.field private mLastGyroscopeDataTime:J

.field private mLastLocation:Landroid/location/Location;

.field private mLastLocationTime:J

.field private mLastMagneticFieldData:[F

.field private mLastMagneticFieldDataTime:J

.field private final mListenersMultiMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mLocationListener:Landroid/location/LocationListener;

.field private final mLocationManager:Landroid/location/LocationManager;

.field private final mMagneticFieldSensor:Landroid/hardware/Sensor;

.field private mOrientation:[F

.field private mR:[F

.field private final mSensorListener:Landroid/hardware/SensorEventListener;

.field private final mSensorManager:Landroid/hardware/SensorManager;

.field private final mSupportedSensors:[I


# direct methods
.method constructor <init>(Landroid/support/car/hardware/CarSensorManager;Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [F

    iput-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerData:[F

    new-array v1, v0, [F

    iput-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastMagneticFieldData:[F

    new-array v1, v0, [F

    iput-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeData:[F

    const/16 v1, 0x10

    new-array v2, v1, [F

    iput-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mR:[F

    new-array v1, v1, [F

    iput-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mI:[F

    new-array v0, v0, [F

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mOrientation:[F

    new-instance v0, Landroid/support/car/hardware/CarSensorsProxy$1;

    invoke-direct {v0, p0}, Landroid/support/car/hardware/CarSensorsProxy$1;-><init>(Landroid/support/car/hardware/CarSensorsProxy;)V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mGpsStatusListener:Landroid/location/GpsStatus$Listener;

    new-instance v0, Landroid/support/car/hardware/CarSensorsProxy$2;

    invoke-direct {v0, p0}, Landroid/support/car/hardware/CarSensorsProxy$2;-><init>(Landroid/support/car/hardware/CarSensorsProxy;)V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationListener:Landroid/location/LocationListener;

    new-instance v0, Landroid/support/car/hardware/CarSensorsProxy$3;

    invoke-direct {v0, p0}, Landroid/support/car/hardware/CarSensorsProxy$3;-><init>(Landroid/support/car/hardware/CarSensorsProxy;)V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    new-instance v0, Landroid/support/car/hardware/CarSensorsProxy$4;

    invoke-direct {v0, p0}, Landroid/support/car/hardware/CarSensorsProxy$4;-><init>(Landroid/support/car/hardware/CarSensorsProxy;)V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mHandler:Landroid/os/Handler;

    const-string v0, "location"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationManager:Landroid/location/LocationManager;

    const-string v0, "sensor"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    iput-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mAccelerometerSensor:Landroid/hardware/Sensor;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    iput-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mMagneticFieldSensor:Landroid/hardware/Sensor;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mGyroscopeSensor:Landroid/hardware/Sensor;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-direct {p0, p2}, Landroid/support/car/hardware/CarSensorsProxy;->initSupportedSensors(Landroid/content/Context;)[I

    move-result-object p2

    iput-object p2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSupportedSensors:[I

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mCarSensorManager:Landroid/support/car/hardware/CarSensorManager;

    return-void
.end method

.method static synthetic access$000(Landroid/support/car/hardware/CarSensorsProxy;)Landroid/location/GpsStatus;
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGpsStatus:Landroid/location/GpsStatus;

    return-object p0
.end method

.method static synthetic access$002(Landroid/support/car/hardware/CarSensorsProxy;Landroid/location/GpsStatus;)Landroid/location/GpsStatus;
    .locals 0

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGpsStatus:Landroid/location/GpsStatus;

    return-object p1
.end method

.method static synthetic access$100(Landroid/support/car/hardware/CarSensorsProxy;)Landroid/location/LocationManager;
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method static synthetic access$1000(Landroid/support/car/hardware/CarSensorsProxy;)[F
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerData:[F

    return-object p0
.end method

.method static synthetic access$1102(Landroid/support/car/hardware/CarSensorsProxy;J)J
    .locals 0

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerDataTime:J

    return-wide p1
.end method

.method static synthetic access$1200(Landroid/support/car/hardware/CarSensorsProxy;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1300(Landroid/support/car/hardware/CarSensorsProxy;)Landroid/support/car/hardware/CarSensorManager;
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mCarSensorManager:Landroid/support/car/hardware/CarSensorManager;

    return-object p0
.end method

.method static synthetic access$202(Landroid/support/car/hardware/CarSensorsProxy;J)J
    .locals 0

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGpsStatusTime:J

    return-wide p1
.end method

.method static synthetic access$300(Landroid/support/car/hardware/CarSensorsProxy;I)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->pushSensorChanges(I)V

    return-void
.end method

.method static synthetic access$402(Landroid/support/car/hardware/CarSensorsProxy;Landroid/location/Location;)Landroid/location/Location;
    .locals 0

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastLocation:Landroid/location/Location;

    return-object p1
.end method

.method static synthetic access$502(Landroid/support/car/hardware/CarSensorsProxy;J)J
    .locals 0

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastLocationTime:J

    return-wide p1
.end method

.method static synthetic access$600(Landroid/support/car/hardware/CarSensorsProxy;)[F
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeData:[F

    return-object p0
.end method

.method static synthetic access$702(Landroid/support/car/hardware/CarSensorsProxy;J)J
    .locals 0

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeDataTime:J

    return-wide p1
.end method

.method static synthetic access$800(Landroid/support/car/hardware/CarSensorsProxy;)[F
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastMagneticFieldData:[F

    return-object p0
.end method

.method static synthetic access$902(Landroid/support/car/hardware/CarSensorsProxy;J)J
    .locals 0

    iput-wide p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastMagneticFieldDataTime:J

    return-wide p1
.end method

.method private createGpsStatusCarSensorEvent(Landroid/location/GpsStatus;)Landroid/support/car/hardware/CarSensorEvent;
    .locals 11

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/location/GpsSatellite;

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v4}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    new-instance v4, Landroid/support/car/hardware/CarSensorEvent;

    iget-wide v6, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGpsStatusTime:J

    mul-int/lit8 v8, v2, 0x4

    add-int/lit8 v9, v2, 0x2

    const/4 v10, 0x0

    const/16 v5, 0x11

    invoke-direct/range {v4 .. v10}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJIII)V

    iget-object p0, v4, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    aput v3, p0, v1

    iget-object p0, v4, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v0, 0x1

    aput v2, p0, v0

    invoke-virtual {p1}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/GpsSatellite;

    mul-int/lit8 v2, v1, 0x4

    iget-object v3, v4, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    invoke-virtual {p1}, Landroid/location/GpsSatellite;->getPrn()I

    move-result v5

    int-to-float v5, v5

    aput v5, v3, v2

    iget-object v3, v4, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {p1}, Landroid/location/GpsSatellite;->getSnr()F

    move-result v6

    aput v6, v3, v5

    iget-object v3, v4, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    add-int/lit8 v5, v2, 0x2

    invoke-virtual {p1}, Landroid/location/GpsSatellite;->getAzimuth()F

    move-result v6

    aput v6, v3, v5

    iget-object v3, v4, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    add-int/lit8 v2, v2, 0x3

    invoke-virtual {p1}, Landroid/location/GpsSatellite;->getElevation()F

    move-result v5

    aput v5, v3, v2

    iget-object v2, v4, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    invoke-virtual {p1}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result p1

    add-int/lit8 v3, v1, 0x2

    aput p1, v2, v3

    add-int/2addr v1, v0

    goto :goto_1

    :cond_3
    return-object v4
.end method

.method private getSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;
    .locals 14

    const-string v0, "[getSensorEvent]: Unsupported sensor type:"

    monitor-enter p0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-eq p1, v6, :cond_4

    const/16 v7, 0xa

    if-eq p1, v7, :cond_3

    const/16 v7, 0xe

    if-eq p1, v7, :cond_2

    const/16 v7, 0x11

    if-eq p1, v7, :cond_1

    const/16 v7, 0x12

    if-eq p1, v7, :cond_0

    :try_start_0
    const-string v2, "CarSensorsProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit p0

    return-object v1

    :cond_0
    iget-wide v7, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeDataTime:J

    cmp-long v0, v7, v4

    if-eqz v0, :cond_5

    new-instance v7, Landroid/support/car/hardware/CarSensorEvent;

    iget-wide v9, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeDataTime:J

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x3

    move v8, p1

    invoke-direct/range {v7 .. v13}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJIII)V

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeData:[F

    aget v0, v0, v3

    aput v0, p1, v3

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeData:[F

    aget v0, v0, v6

    aput v0, p1, v6

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGyroscopeData:[F

    aget v0, v0, v2

    aput v0, p1, v2

    goto :goto_0

    :cond_1
    iget-wide v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGpsStatusTime:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_5

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastGpsStatus:Landroid/location/GpsStatus;

    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->createGpsStatusCarSensorEvent(Landroid/location/GpsStatus;)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object v1

    goto/16 :goto_1

    :cond_2
    move v8, p1

    iget-wide v9, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerDataTime:J

    cmp-long p1, v9, v4

    if-eqz p1, :cond_5

    new-instance v7, Landroid/support/car/hardware/CarSensorEvent;

    iget-wide v9, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerDataTime:J

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x3

    invoke-direct/range {v7 .. v13}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJIII)V

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerData:[F

    aget v0, v0, v3

    aput v0, p1, v3

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerData:[F

    aget v0, v0, v6

    aput v0, p1, v6

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerData:[F

    aget v0, v0, v2

    aput v0, p1, v2

    :goto_0
    move-object v1, v7

    goto/16 :goto_1

    :cond_3
    move v8, p1

    iget-wide v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastLocationTime:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_5

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent;

    iget-wide v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastLocationTime:J

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v4, 0x6

    move v1, v8

    invoke-direct/range {v0 .. v6}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJIII)V

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastLocation:Landroid/location/Location;

    invoke-direct {p0, v0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->populateLocationCarSensorEvent(Landroid/support/car/hardware/CarSensorEvent;Landroid/location/Location;)V

    move-object v1, v0

    goto :goto_1

    :cond_4
    move v8, p1

    iget-wide v9, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastMagneticFieldDataTime:J

    cmp-long p1, v9, v4

    if-eqz p1, :cond_5

    iget-wide v9, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerDataTime:J

    cmp-long p1, v9, v4

    if-eqz p1, :cond_5

    new-instance v7, Landroid/support/car/hardware/CarSensorEvent;

    iget-wide v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastMagneticFieldDataTime:J

    iget-wide v4, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerDataTime:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x3

    invoke-direct/range {v7 .. v13}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJIII)V

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mR:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mI:[F

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastAccelerometerData:[F

    iget-object v4, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLastMagneticFieldData:[F

    invoke-static {p1, v0, v1, v4}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mR:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mOrientation:[F

    invoke-static {p1, v0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mOrientation:[F

    aget v0, v0, v3

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, p1, v3

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mOrientation:[F

    aget v0, v0, v6

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, p1, v6

    iget-object p1, v7, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mOrientation:[F

    aget v0, v0, v2

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, p1, v2

    goto :goto_0

    :cond_5
    :goto_1
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private initSupportedSensors(Landroid/content/Context;)[I
    .locals 2

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "android.hardware.sensor.compass"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "android.hardware.sensor.accelerometer"

    if-eqz v0, :cond_0

    invoke-virtual {p1, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-virtual {p1, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v0, "android.hardware.sensor.gyroscope"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0x12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string v0, "android.hardware.location"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/16 p1, 0xa

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 p1, 0x11

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    invoke-static {p0}, Landroid/support/car/hardware/CarSensorsProxy;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p0

    return-object p0
.end method

.method private populateLocationCarSensorEvent(Landroid/support/car/hardware/CarSensorEvent;Landroid/location/Location;)V
    .locals 6

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p0, p1, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    const-wide v2, 0x416312d000000000L    # 1.0E7

    mul-double/2addr v0, v2

    double-to-int v0, v0

    const/4 v1, 0x1

    aput v0, p0, v1

    iget-object p0, p1, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    mul-double/2addr v4, v2

    double-to-int v0, v4

    aput v0, p0, v1

    invoke-virtual {p2}, Landroid/location/Location;->hasAccuracy()Z

    move-result p0

    const/4 v0, 0x3

    if-eqz p0, :cond_1

    iget-object p0, p1, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x2

    invoke-virtual {p2}, Landroid/location/Location;->getAccuracy()F

    move-result v2

    aput v2, p0, v1

    const/4 p0, 0x7

    goto :goto_0

    :cond_1
    move p0, v0

    :goto_0
    invoke-virtual {p2}, Landroid/location/Location;->hasAltitude()Z

    move-result v1

    if-eqz v1, :cond_2

    or-int/lit8 p0, p0, 0x8

    iget-object v1, p1, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    invoke-virtual {p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, v1, v0

    :cond_2
    invoke-virtual {p2}, Landroid/location/Location;->hasSpeed()Z

    move-result v0

    if-eqz v0, :cond_3

    or-int/lit8 p0, p0, 0x10

    iget-object v0, p1, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x4

    invoke-virtual {p2}, Landroid/location/Location;->getSpeed()F

    move-result v2

    aput v2, v0, v1

    :cond_3
    invoke-virtual {p2}, Landroid/location/Location;->hasBearing()Z

    move-result v0

    if-eqz v0, :cond_4

    or-int/lit8 p0, p0, 0x20

    iget-object v0, p1, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x5

    invoke-virtual {p2}, Landroid/location/Location;->getBearing()F

    move-result p2

    aput p2, v0, v1

    :cond_4
    iget-object p1, p1, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 p2, 0x0

    aput p0, p1, p2

    return-void
.end method

.method private pushSensorChanges(I)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->getSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private static toIntArray(Ljava/util/Collection;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private updateSensorListeners()V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationManager:Landroid/location/LocationManager;

    const-string v2, "gps"

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationManager:Landroid/location/LocationManager;

    const-string v3, "gps"

    const/4 v6, 0x0

    iget-object v7, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationListener:Landroid/location/LocationListener;

    const-wide/16 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationManager:Landroid/location/LocationManager;

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :goto_0
    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mLocationManager:Landroid/location/LocationManager;

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mGpsStatusListener:Landroid/location/GpsStatus$Listener;

    invoke-virtual {v2, v1}, Landroid/location/LocationManager;->addGpsStatusListener(Landroid/location/GpsStatus$Listener;)Z

    goto :goto_1

    :cond_1
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mGpsStatusListener:Landroid/location/GpsStatus$Listener;

    invoke-virtual {v2, v1}, Landroid/location/LocationManager;->removeGpsStatusListener(Landroid/location/GpsStatus$Listener;)V

    :goto_1
    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    iget-object v5, p0, Landroid/support/car/hardware/CarSensorsProxy;->mAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v1, v4, v5}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_3

    :cond_3
    :goto_2
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    iget-object v5, p0, Landroid/support/car/hardware/CarSensorsProxy;->mAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v1, v4, v5, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :goto_3
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_4

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Landroid/support/car/hardware/CarSensorsProxy;->mMagneticFieldSensor:Landroid/hardware/Sensor;

    invoke-virtual {v2, v1, v4, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_4

    :cond_4
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Landroid/support/car/hardware/CarSensorsProxy;->mMagneticFieldSensor:Landroid/hardware/Sensor;

    invoke-virtual {v2, v1, v4}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    :goto_4
    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_5

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mGyroscopeSensor:Landroid/hardware/Sensor;

    invoke-virtual {v1, v0, p0, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void

    :cond_5
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSensorListener:Landroid/hardware/SensorEventListener;

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mGyroscopeSensor:Landroid/hardware/Sensor;

    invoke-virtual {v1, v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public getLatestSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;
    .locals 0

    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->getSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedSensors()[I
    .locals 0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSupportedSensors:[I

    return-object p0
.end method

.method public isSensorSupported(I)Z
    .locals 4

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mSupportedSensors:[I

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    if-ne v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public registerSensorListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object p3, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    const/4 v0, 0x1

    if-nez p3, :cond_0

    iget-object p3, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move p3, v0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-direct {p0, p2}, Landroid/support/car/hardware/CarSensorsProxy;->pushSensorChanges(I)V

    if-eqz p3, :cond_1

    invoke-direct {p0}, Landroid/support/car/hardware/CarSensorsProxy;->updateSensorListeners()V

    :cond_1
    return v0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public unregisterSensorListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V
    .locals 4

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    invoke-interface {v3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    invoke-interface {v3, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    invoke-direct {p0}, Landroid/support/car/hardware/CarSensorsProxy;->updateSensorListeners()V

    :cond_5
    :goto_2
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public unregisterSensorListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;I)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorsProxy;->mListenersMultiMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    invoke-direct {p0}, Landroid/support/car/hardware/CarSensorsProxy;->updateSensorListeners()V

    :cond_2
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
