.class public Landroid/support/car/hardware/CarSensorEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/hardware/CarSensorEvent$AccelerometerData;,
        Landroid/support/car/hardware/CarSensorEvent$CarAbsActiveData;,
        Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;,
        Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;,
        Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;,
        Landroid/support/car/hardware/CarSensorEvent$CompassData;,
        Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;,
        Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;,
        Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;,
        Landroid/support/car/hardware/CarSensorEvent$GearData;,
        Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;,
        Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;,
        Landroid/support/car/hardware/CarSensorEvent$NightData;,
        Landroid/support/car/hardware/CarSensorEvent$OdometerData;,
        Landroid/support/car/hardware/CarSensorEvent$ParkingBrakeData;,
        Landroid/support/car/hardware/CarSensorEvent$RpmData;
    }
.end annotation


# static fields
.field public static final DRIVE_STATUS_FULLY_RESTRICTED:I = 0x1f

.field public static final DRIVE_STATUS_LIMIT_MESSAGE_LEN:I = 0x10

.field public static final DRIVE_STATUS_NO_CONFIG:I = 0x8

.field public static final DRIVE_STATUS_NO_KEYBOARD_INPUT:I = 0x2

.field public static final DRIVE_STATUS_NO_VIDEO:I = 0x1

.field public static final DRIVE_STATUS_NO_VOICE_INPUT:I = 0x4

.field public static final DRIVE_STATUS_UNRESTRICTED:I = 0x0

.field private static final EMPTY_FLOAT_ARRAY:[F

.field private static final EMPTY_INT_ARRAY:[I

.field private static final EMPTY_LONG_ARRAY:[J

.field public static final GEAR_DRIVE:I = 0x64

.field public static final GEAR_EIGHTH:I = 0x8

.field public static final GEAR_FIFTH:I = 0x5

.field public static final GEAR_FIRST:I = 0x1

.field public static final GEAR_FOURTH:I = 0x4

.field public static final GEAR_NEUTRAL:I = 0x0

.field public static final GEAR_NINTH:I = 0x9

.field public static final GEAR_PARK:I = 0x65

.field public static final GEAR_REVERSE:I = 0x66

.field public static final GEAR_SECOND:I = 0x2

.field public static final GEAR_SEVENTH:I = 0x7

.field public static final GEAR_SIXTH:I = 0x6

.field public static final GEAR_TENTH:I = 0xa

.field public static final GEAR_THIRD:I = 0x3

.field public static final INDEX_ACCELEROMETER_X:I = 0x0

.field public static final INDEX_ACCELEROMETER_Y:I = 0x1

.field public static final INDEX_ACCELEROMETER_Z:I = 0x2

.field public static final INDEX_COMPASS_BEARING:I = 0x0

.field public static final INDEX_COMPASS_PITCH:I = 0x1

.field public static final INDEX_COMPASS_ROLL:I = 0x2

.field public static final INDEX_ENVIRONMENT_PRESSURE:I = 0x1

.field public static final INDEX_ENVIRONMENT_TEMPERATURE:I = 0x0

.field public static final INDEX_FUEL_LEVEL_IN_DISTANCE:I = 0x1

.field public static final INDEX_FUEL_LEVEL_IN_PERCENTILE:I = 0x0

.field public static final INDEX_FUEL_LOW_WARNING:I = 0x0

.field public static final INDEX_GPS_SATELLITE_ARRAY_FLOAT_INTERVAL:I = 0x4

.field public static final INDEX_GPS_SATELLITE_ARRAY_FLOAT_OFFSET:I = 0x0

.field public static final INDEX_GPS_SATELLITE_ARRAY_INT_INTERVAL:I = 0x1

.field public static final INDEX_GPS_SATELLITE_ARRAY_INT_OFFSET:I = 0x2

.field public static final INDEX_GPS_SATELLITE_AZIMUTH_OFFSET:I = 0x2

.field public static final INDEX_GPS_SATELLITE_ELEVATION_OFFSET:I = 0x3

.field public static final INDEX_GPS_SATELLITE_NUMBER_IN_USE:I = 0x0

.field public static final INDEX_GPS_SATELLITE_NUMBER_IN_VIEW:I = 0x1

.field public static final INDEX_GPS_SATELLITE_PRN_OFFSET:I = 0x0

.field public static final INDEX_GPS_SATELLITE_SNR_OFFSET:I = 0x1

.field public static final INDEX_GYROSCOPE_X:I = 0x0

.field public static final INDEX_GYROSCOPE_Y:I = 0x1

.field public static final INDEX_GYROSCOPE_Z:I = 0x2

.field public static final INDEX_LOCATION_ACCURACY:I = 0x2

.field public static final INDEX_LOCATION_ALTITUDE:I = 0x3

.field public static final INDEX_LOCATION_BEARING:I = 0x5

.field public static final INDEX_LOCATION_LATITUDE:I = 0x0

.field public static final INDEX_LOCATION_LATITUDE_INTS:I = 0x1

.field public static final INDEX_LOCATION_LONGITUDE:I = 0x1

.field public static final INDEX_LOCATION_LONGITUDE_INTS:I = 0x2

.field public static final INDEX_LOCATION_MAX:I = 0x5

.field public static final INDEX_LOCATION_SPEED:I = 0x4

.field public static final INDEX_WHEEL_DISTANCE_FRONT_LEFT:I = 0x1

.field public static final INDEX_WHEEL_DISTANCE_FRONT_RIGHT:I = 0x2

.field public static final INDEX_WHEEL_DISTANCE_REAR_LEFT:I = 0x4

.field public static final INDEX_WHEEL_DISTANCE_REAR_RIGHT:I = 0x3

.field public static final INDEX_WHEEL_DISTANCE_RESET_COUNT:I = 0x0

.field private static final MILLI_IN_NANOS:J = 0xf4240L


# instance fields
.field private final floatInterval:I

.field private final floatOffset:I

.field public final floatValues:[F

.field private final intInterval:I

.field private final intOffset:I

.field public final intValues:[I

.field public final longValues:[J

.field public final sensorType:I

.field public final timestamp:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [F

    sput-object v1, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_FLOAT_ARRAY:[F

    new-array v1, v0, [I

    sput-object v1, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_INT_ARRAY:[I

    new-array v0, v0, [J

    sput-object v0, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_LONG_ARRAY:[J

    return-void
.end method

.method public constructor <init>(IJIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intOffset:I

    const/4 v0, 0x1

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intInterval:I

    const/4 v0, 0x0

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatOffset:I

    const/4 v0, 0x4

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatInterval:I

    iput p1, p0, Landroid/support/car/hardware/CarSensorEvent;->sensorType:I

    iput-wide p2, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    new-array p1, p4, [F

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    new-array p1, p5, [I

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    new-array p1, p6, [J

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->longValues:[J

    return-void
.end method

.method public constructor <init>(IJ[F[B[J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intOffset:I

    const/4 v0, 0x1

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intInterval:I

    const/4 v0, 0x0

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatOffset:I

    const/4 v1, 0x4

    iput v1, p0, Landroid/support/car/hardware/CarSensorEvent;->floatInterval:I

    iput p1, p0, Landroid/support/car/hardware/CarSensorEvent;->sensorType:I

    iput-wide p2, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    if-nez p4, :cond_0

    sget-object p4, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_FLOAT_ARRAY:[F

    :cond_0
    iput-object p4, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    if-nez p5, :cond_1

    sget-object p1, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_INT_ARRAY:[I

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    goto :goto_1

    :cond_1
    array-length p1, p5

    new-array p1, p1, [I

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    :goto_0
    array-length p1, p5

    if-ge v0, p1, :cond_2

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    aget-byte p2, p5, v0

    aput p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez p6, :cond_3

    sget-object p6, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_LONG_ARRAY:[J

    :cond_3
    iput-object p6, p0, Landroid/support/car/hardware/CarSensorEvent;->longValues:[J

    return-void
.end method

.method public constructor <init>(IJ[F[I[J)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intOffset:I

    const/4 v0, 0x1

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intInterval:I

    const/4 v0, 0x0

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatOffset:I

    const/4 v0, 0x4

    iput v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatInterval:I

    iput p1, p0, Landroid/support/car/hardware/CarSensorEvent;->sensorType:I

    iput-wide p2, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    if-nez p4, :cond_0

    sget-object p4, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_FLOAT_ARRAY:[F

    :cond_0
    iput-object p4, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    if-nez p5, :cond_1

    sget-object p5, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_INT_ARRAY:[I

    :cond_1
    iput-object p5, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    if-nez p6, :cond_2

    sget-object p6, Landroid/support/car/hardware/CarSensorEvent;->EMPTY_LONG_ARRAY:[J

    :cond_2
    iput-object p6, p0, Landroid/support/car/hardware/CarSensorEvent;->longValues:[J

    return-void
.end method

.method private checkType(I)V
    .locals 1

    iget v0, p0, Landroid/support/car/hardware/CarSensorEvent;->sensorType:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Landroid/support/car/hardware/CarSensorEvent;->sensorType:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid sensor type: expected %d, got %d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getAccelerometerData()Landroid/support/car/hardware/CarSensorEvent$AccelerometerData;
    .locals 8

    const/16 v0, 0xe

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v5, v0, v1

    const/4 v1, 0x1

    aget v6, v0, v1

    const/4 v1, 0x2

    aget v7, v0, v1

    new-instance v2, Landroid/support/car/hardware/CarSensorEvent$AccelerometerData;

    iget-wide v3, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct/range {v2 .. v7}, Landroid/support/car/hardware/CarSensorEvent$AccelerometerData;-><init>(JFFF)V

    return-object v2
.end method

.method public getCarAbsActiveData()Landroid/support/car/hardware/CarSensorEvent$CarAbsActiveData;
    .locals 4

    const/16 v0, 0x18

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$CarAbsActiveData;

    iget-wide v2, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct {v0, v2, v3, v1}, Landroid/support/car/hardware/CarSensorEvent$CarAbsActiveData;-><init>(JZ)V

    return-object v0
.end method

.method public getCarSpeedData()Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;

    iget-wide v1, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v3, 0x0

    aget p0, p0, v3

    invoke-direct {v0, v1, v2, p0}, Landroid/support/car/hardware/CarSensorEvent$CarSpeedData;-><init>(JF)V

    return-object v0
.end method

.method public getCarTractionControlActiveData()Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;
    .locals 4

    const/16 v0, 0x19

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;

    iget-wide v2, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct {v0, v2, v3, v1}, Landroid/support/car/hardware/CarSensorEvent$CarTractionControlActiveData;-><init>(JZ)V

    return-object v0
.end method

.method public getCarWheelTickDistanceData()Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;
    .locals 15

    const/16 v0, 0x17

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->longValues:[J

    const/4 v1, 0x0

    aget-wide v5, v0, v1

    const/4 v1, 0x1

    aget-wide v7, v0, v1

    const/4 v1, 0x2

    aget-wide v9, v0, v1

    const/4 v1, 0x3

    aget-wide v11, v0, v1

    const/4 v1, 0x4

    aget-wide v13, v0, v1

    new-instance v2, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;

    iget-wide v3, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct/range {v2 .. v14}, Landroid/support/car/hardware/CarSensorEvent$CarWheelTickDistanceData;-><init>(JJJJJJ)V

    return-object v2
.end method

.method public getCompassData()Landroid/support/car/hardware/CarSensorEvent$CompassData;
    .locals 7

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    new-instance v1, Landroid/support/car/hardware/CarSensorEvent$CompassData;

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v2, 0x0

    aget v4, p0, v2

    aget v5, p0, v0

    const/4 v0, 0x2

    aget v6, p0, v0

    const-wide/16 v2, 0x0

    invoke-direct/range {v1 .. v6}, Landroid/support/car/hardware/CarSensorEvent$CompassData;-><init>(JFFF)V

    return-object v1
.end method

.method public getDrivingStatusData()Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;
    .locals 4

    const/16 v0, 0xb

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;

    iget-wide v1, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v3, 0x0

    aget p0, p0, v3

    invoke-direct {v0, v1, v2, p0}, Landroid/support/car/hardware/CarSensorEvent$DrivingStatusData;-><init>(JI)V

    return-object v0
.end method

.method public getEnvironmentData()Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;
    .locals 5

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    new-instance v2, Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;

    iget-wide v3, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct {v2, v3, v4, v1, v0}, Landroid/support/car/hardware/CarSensorEvent$EnvironmentData;-><init>(JFF)V

    return-object v2
.end method

.method public getFuelLevelData()Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;
    .locals 12

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    const/high16 v4, -0x40800000    # -1.0f

    if-eqz v0, :cond_1

    aget v5, v0, v1

    const/4 v6, 0x0

    cmpl-float v7, v5, v6

    if-ltz v7, :cond_0

    float-to-int v3, v5

    :cond_0
    aget v0, v0, v2

    cmpl-float v5, v0, v6

    if-ltz v5, :cond_1

    move v10, v0

    move v9, v3

    goto :goto_0

    :cond_1
    move v9, v3

    move v10, v4

    :goto_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    aget v0, v0, v1

    if-ne v0, v2, :cond_2

    move v11, v2

    goto :goto_1

    :cond_2
    move v11, v1

    :goto_1
    new-instance v6, Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;

    iget-wide v7, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct/range {v6 .. v11}, Landroid/support/car/hardware/CarSensorEvent$FuelLevelData;-><init>(JIFZ)V

    return-object v6
.end method

.method public getGearData()Landroid/support/car/hardware/CarSensorEvent$GearData;
    .locals 4

    const/4 v0, 0x7

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$GearData;

    iget-wide v1, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v3, 0x0

    aget p0, p0, v3

    invoke-direct {v0, v1, v2, p0}, Landroid/support/car/hardware/CarSensorEvent$GearData;-><init>(JI)V

    return-object v0
.end method

.method public getGpsSatelliteData(Z)Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;
    .locals 13

    const/16 v0, 0x11

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v5, v0, v1

    const/4 v2, 0x1

    aget v6, v0, v2

    if-eqz p1, :cond_2

    if-ltz v6, :cond_2

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    array-length p1, p1

    div-int/lit8 p1, p1, 0x4

    new-array v0, p1, [Z

    new-array v3, p1, [I

    new-array v4, p1, [F

    new-array v7, p1, [F

    new-array v8, p1, [F

    move v9, v1

    :goto_0
    if-ge v9, p1, :cond_1

    mul-int/lit8 v10, v9, 0x4

    iget-object v11, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    add-int/lit8 v12, v9, 0x2

    aget v11, v11, v12

    if-eqz v11, :cond_0

    move v11, v2

    goto :goto_1

    :cond_0
    move v11, v1

    :goto_1
    aput-boolean v11, v0, v9

    iget-object v11, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    aget v11, v11, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    aput v11, v3, v9

    iget-object v11, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    add-int/lit8 v12, v10, 0x1

    aget v12, v11, v12

    aput v12, v4, v9

    add-int/lit8 v12, v10, 0x2

    aget v12, v11, v12

    aput v12, v7, v9

    add-int/lit8 v10, v10, 0x3

    aget v10, v11, v10

    aput v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    move-object v9, v4

    move-object v10, v7

    move-object v11, v8

    move-object v7, v0

    move-object v8, v3

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    move-object v7, v0

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    :goto_2
    new-instance v2, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;

    iget-wide v3, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct/range {v2 .. v11}, Landroid/support/car/hardware/CarSensorEvent$GpsSatelliteData;-><init>(JII[Z[I[F[F[F)V

    return-object v2
.end method

.method public getGyroscopeData()Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;
    .locals 8

    const/16 v0, 0x12

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v5, v0, v1

    const/4 v1, 0x1

    aget v6, v0, v1

    const/4 v1, 0x2

    aget v7, v0, v1

    new-instance v2, Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;

    iget-wide v3, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-direct/range {v2 .. v7}, Landroid/support/car/hardware/CarSensorEvent$GyroscopeData;-><init>(JFFF)V

    return-object v2
.end method

.method public getLocation(Landroid/location/Location;)Landroid/location/Location;
    .locals 7

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    if-nez p1, :cond_0

    new-instance p1, Landroid/location/Location;

    const-string v0, "Car-GPS"

    invoke-direct {p1, v0}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v1, v0, v1

    and-int/lit8 v2, v1, 0x1

    const-wide v3, 0x3e7ad7f29abcaf48L    # 1.0E-7

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-double v5, v0

    mul-double/2addr v5, v3

    invoke-virtual {p1, v5, v6}, Landroid/location/Location;->setLatitude(D)V

    :cond_1
    and-int/lit8 v0, v1, 0x2

    const/4 v2, 0x2

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    aget v0, v0, v2

    int-to-double v5, v0

    mul-double/2addr v5, v3

    invoke-virtual {p1, v5, v6}, Landroid/location/Location;->setLongitude(D)V

    :cond_2
    and-int/lit8 v0, v1, 0x4

    if-eqz v0, :cond_3

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    aget v0, v0, v2

    invoke-virtual {p1, v0}, Landroid/location/Location;->setAccuracy(F)V

    :cond_3
    and-int/lit8 v0, v1, 0x8

    if-eqz v0, :cond_4

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v2, 0x3

    aget v0, v0, v2

    float-to-double v2, v0

    invoke-virtual {p1, v2, v3}, Landroid/location/Location;->setAltitude(D)V

    :cond_4
    and-int/lit8 v0, v1, 0x10

    if-eqz v0, :cond_5

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v2, 0x4

    aget v0, v0, v2

    invoke-virtual {p1, v0}, Landroid/location/Location;->setSpeed(F)V

    :cond_5
    and-int/lit8 v0, v1, 0x20

    if-eqz v0, :cond_6

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x5

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/location/Location;->setBearing(F)V

    :cond_6
    iget-wide v0, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/location/Location;->setElapsedRealtimeNanos(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    iget-wide v4, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    sub-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Landroid/location/Location;->setTime(J)V

    return-object p1
.end method

.method public getNightData()Landroid/support/car/hardware/CarSensorEvent$NightData;
    .locals 4

    const/16 v0, 0x9

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-wide v0, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v2, 0x0

    aget p0, p0, v2

    const/4 v3, 0x1

    if-ne p0, v3, :cond_0

    move v2, v3

    :cond_0
    new-instance p0, Landroid/support/car/hardware/CarSensorEvent$NightData;

    invoke-direct {p0, v0, v1, v2}, Landroid/support/car/hardware/CarSensorEvent$NightData;-><init>(JZ)V

    return-object p0
.end method

.method public getOdometerData()Landroid/support/car/hardware/CarSensorEvent$OdometerData;
    .locals 4

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$OdometerData;

    iget-wide v1, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v3, 0x0

    aget p0, p0, v3

    invoke-direct {v0, v1, v2, p0}, Landroid/support/car/hardware/CarSensorEvent$OdometerData;-><init>(JF)V

    return-object v0
.end method

.method public getParkingBrakeData()Landroid/support/car/hardware/CarSensorEvent$ParkingBrakeData;
    .locals 4

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    iget-wide v0, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v2, 0x0

    aget p0, p0, v2

    const/4 v3, 0x1

    if-ne p0, v3, :cond_0

    move v2, v3

    :cond_0
    new-instance p0, Landroid/support/car/hardware/CarSensorEvent$ParkingBrakeData;

    invoke-direct {p0, v0, v1, v2}, Landroid/support/car/hardware/CarSensorEvent$ParkingBrakeData;-><init>(JZ)V

    return-object p0
.end method

.method public getRpmData()Landroid/support/car/hardware/CarSensorEvent$RpmData;
    .locals 4

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/support/car/hardware/CarSensorEvent;->checkType(I)V

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent$RpmData;

    iget-wide v1, p0, Landroid/support/car/hardware/CarSensorEvent;->timestamp:J

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v3, 0x0

    aget p0, p0, v3

    invoke-direct {v0, v1, v2, p0}, Landroid/support/car/hardware/CarSensorEvent$RpmData;-><init>(JF)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "type:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/support/car/hardware/CarSensorEvent;->sensorType:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    const-string v2, " "

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    array-length v1, v1

    if-lez v1, :cond_0

    const-string v1, " float values:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorEvent;->floatValues:[F

    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_0

    aget v6, v1, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    if-eqz v1, :cond_1

    array-length v1, v1

    if-lez v1, :cond_1

    const-string v1, " int values:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorEvent;->intValues:[I

    array-length v4, v1

    move v5, v3

    :goto_1
    if-ge v5, v4, :cond_1

    aget v6, v1, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Landroid/support/car/hardware/CarSensorEvent;->longValues:[J

    if-eqz v1, :cond_2

    array-length v1, v1

    if-lez v1, :cond_2

    const-string v1, " long values:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorEvent;->longValues:[J

    array-length v1, p0

    :goto_2
    if-ge v3, v1, :cond_2

    aget-wide v4, p0, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
