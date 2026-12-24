.class public abstract Landroid/support/car/hardware/CarSensorManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/car/CarManagerBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;,
        Landroid/support/car/hardware/CarSensorManager$SensorRate;,
        Landroid/support/car/hardware/CarSensorManager$SensorType;
    }
.end annotation


# static fields
.field public static final SENSOR_RATE_FAST:I = 0x1

.field public static final SENSOR_RATE_FASTEST:I = 0x0

.field public static final SENSOR_RATE_NORMAL:I = 0x3

.field public static final SENSOR_RATE_UI:I = 0x2

.field public static final SENSOR_TYPE_ABS_ACTIVE:I = 0x18

.field public static final SENSOR_TYPE_ACCELEROMETER:I = 0xe

.field public static final SENSOR_TYPE_CAR_SPEED:I = 0x2

.field public static final SENSOR_TYPE_COMPASS:I = 0x1

.field public static final SENSOR_TYPE_DRIVING_STATUS:I = 0xb

.field public static final SENSOR_TYPE_ENVIRONMENT:I = 0xc

.field public static final SENSOR_TYPE_FUEL_LEVEL:I = 0x5

.field public static final SENSOR_TYPE_GEAR:I = 0x7

.field public static final SENSOR_TYPE_GPS_SATELLITE:I = 0x11

.field public static final SENSOR_TYPE_GYROSCOPE:I = 0x12

.field public static final SENSOR_TYPE_LOCATION:I = 0xa

.field public static final SENSOR_TYPE_NIGHT:I = 0x9

.field public static final SENSOR_TYPE_ODOMETER:I = 0x4

.field public static final SENSOR_TYPE_PARKING_BRAKE:I = 0x6

.field public static final SENSOR_TYPE_RESERVED13:I = 0xd

.field public static final SENSOR_TYPE_RESERVED15:I = 0xf

.field public static final SENSOR_TYPE_RESERVED16:I = 0x10

.field public static final SENSOR_TYPE_RESERVED19:I = 0x13

.field public static final SENSOR_TYPE_RESERVED20:I = 0x14

.field public static final SENSOR_TYPE_RESERVED21:I = 0x15

.field public static final SENSOR_TYPE_RESERVED22:I = 0x16

.field public static final SENSOR_TYPE_RESERVED8:I = 0x8

.field public static final SENSOR_TYPE_RPM:I = 0x3

.field public static final SENSOR_TYPE_TRACTION_CONTROL_ACTIVE:I = 0x19

.field public static final SENSOR_TYPE_VENDOR_EXTENSION_END:I = 0x6fffffff

.field public static final SENSOR_TYPE_VENDOR_EXTENSION_START:I = 0x60000000

.field public static final SENSOR_TYPE_WHEEL_TICK_DISTANCE:I = 0x17


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract addListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract getLatestSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getSensorConfig(I)Landroid/support/car/hardware/CarSensorConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getSupportedSensors()[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isSensorSupported(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract removeListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V
.end method

.method public abstract removeListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;I)V
.end method
