.class public Landroid/support/car/Car;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/Car$ConnectionType;
    }
.end annotation


# static fields
.field public static final APP_FOCUS_SERVICE:Ljava/lang/String; = "app_focus"

.field public static final AUDIO_SERVICE:Ljava/lang/String; = "audio"

.field public static final CAR_NAVIGATION_SERVICE:Ljava/lang/String; = "car_navigation_service"

.field private static final CLASS_TO_SERVICE_NAME:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CONNECTION_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONNECTION_TYPE_ADB_EMULATOR:I = 0x4

.field public static final CONNECTION_TYPE_EMBEDDED:I = 0x5

.field public static final CONNECTION_TYPE_EMULATOR:I = 0x0

.field public static final CONNECTION_TYPE_ON_DEVICE_EMULATOR:I = 0x3

.field public static final CONNECTION_TYPE_UNKNOWN:I = -0x1

.field public static final CONNECTION_TYPE_USB:I = 0x1

.field public static final CONNECTION_TYPE_WIFI:I = 0x2

.field private static final FEATURE_AUTOMOTIVE:Ljava/lang/String; = "android.hardware.type.automotive"

.field public static final INFO_SERVICE:Ljava/lang/String; = "info"

.field public static final NAVIGATION_STATUS_SERVICE:Ljava/lang/String; = "car_navigation_service"

.field public static final PACKAGE_SERVICE:Ljava/lang/String; = "package"

.field public static final PERMISSION_CAR_CONTROL_AUDIO_VOLUME:Ljava/lang/String; = "android.car.permission.CAR_CONTROL_AUDIO_VOLUME"

.field public static final PERMISSION_CAR_NAVIGATION_MANAGER:Ljava/lang/String; = "android.car.permission.PERMISSION_CAR_NAVIGATION_MANAGER"

.field public static final PERMISSION_FUEL:Ljava/lang/String; = "android.car.permission.CAR_FUEL"

.field public static final PERMISSION_MILEAGE:Ljava/lang/String; = "android.car.permission.CAR_MILEAGE"

.field public static final PERMISSION_SPEED:Ljava/lang/String; = "android.car.permission.CAR_SPEED"

.field public static final PERMISSION_VEHICLE_DYNAMICS_STATE:Ljava/lang/String; = "android.car.permission.VEHICLE_DYNAMICS_STATE"

.field public static final PERMISSION_VENDOR_EXTENSION:Ljava/lang/String; = "android.car.permission.CAR_VENDOR_EXTENSION"

.field private static final PROJECTED_CAR_SERVICE_LOADER:Ljava/lang/String; = "com.google.android.apps.auto.sdk.service.CarServiceLoaderGms"

.field public static final SENSOR_SERVICE:Ljava/lang/String; = "sensor"

.field private static final STATE_CONNECTED:I = 0x2

.field private static final STATE_CONNECTING:I = 0x1

.field private static final STATE_DISCONNECTED:I = 0x0

.field private static final TAG:Ljava/lang/String; = "CAR.SUPPORT.LIB.CAR"


# instance fields
.field private final mCarConnectionCallback:Landroid/support/car/CarConnectionCallback;

.field private final mCarConnectionCallbackProxy:Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

.field private final mCarManagerLock:Ljava/lang/Object;

.field private final mCarServiceLoader:Landroid/support/car/CarServiceLoader;

.field private mConnectionState:I

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mServiceMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/support/car/CarManagerBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-class v1, Landroid/support/car/hardware/CarSensorManager;

    const-string v2, "sensor"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v1, Landroid/support/car/CarInfoManager;

    const-string v2, "info"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v1, Landroid/support/car/CarAppFocusManager;

    const-string v2, "app_focus"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v1, Landroid/support/car/content/pm/CarPackageManager;

    const-string v2, "package"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v1, Landroid/support/car/media/CarAudioManager;

    const-string v2, "audio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v1, Landroid/support/car/navigation/CarNavigationStatusManager;

    const-string v2, "car_navigation_service"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Landroid/support/car/Car;->CLASS_TO_SERVICE_NAME:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Landroid/support/car/Car;->CONNECTION_TYPES:Ljava/util/Set;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/support/car/CarConnectionCallback;Landroid/os/Handler;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/support/car/Car$1;

    invoke-direct {v0, p0}, Landroid/support/car/Car$1;-><init>(Landroid/support/car/Car;)V

    iput-object v0, p0, Landroid/support/car/Car;->mCarConnectionCallbackProxy:Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Landroid/support/car/Car;->mCarManagerLock:Ljava/lang/Object;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Landroid/support/car/Car;->mServiceMap:Ljava/util/HashMap;

    iput-object p1, p0, Landroid/support/car/Car;->mContext:Landroid/content/Context;

    iput-object p2, p0, Landroid/support/car/Car;->mCarConnectionCallback:Landroid/support/car/CarConnectionCallback;

    if-nez p3, :cond_0

    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p3, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :cond_0
    iput-object p3, p0, Landroid/support/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {p2, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Landroid/support/car/CarServiceLoaderEmbedded;

    invoke-direct {p2, p1, v0, p3}, Landroid/support/car/CarServiceLoaderEmbedded;-><init>(Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)V

    iput-object p2, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    return-void

    :cond_1
    const-string p2, "com.google.android.apps.auto.sdk.service.CarServiceLoaderGms"

    invoke-direct {p0, p2, p1, v0, p3}, Landroid/support/car/Car;->loadCarServiceLoader(Ljava/lang/String;Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)Landroid/support/car/CarServiceLoader;

    move-result-object p1

    iput-object p1, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    return-void
.end method

.method public constructor <init>(Landroid/support/car/CarServiceLoader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/support/car/Car$1;

    invoke-direct {v0, p0}, Landroid/support/car/Car$1;-><init>(Landroid/support/car/Car;)V

    iput-object v0, p0, Landroid/support/car/Car;->mCarConnectionCallbackProxy:Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/support/car/Car;->mCarManagerLock:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/support/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Landroid/support/car/CarServiceLoader;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iput-object p1, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    invoke-virtual {p1}, Landroid/support/car/CarServiceLoader;->getEventHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Landroid/support/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/support/car/CarServiceLoader;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroid/support/car/Car;->mContext:Landroid/content/Context;

    const/4 p1, 0x2

    iput p1, p0, Landroid/support/car/Car;->mConnectionState:I

    const/4 p1, 0x0

    iput-object p1, p0, Landroid/support/car/Car;->mCarConnectionCallback:Landroid/support/car/CarConnectionCallback;

    return-void

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method static synthetic access$000(Landroid/support/car/Car;)I
    .locals 0

    iget p0, p0, Landroid/support/car/Car;->mConnectionState:I

    return p0
.end method

.method static synthetic access$002(Landroid/support/car/Car;I)I
    .locals 0

    iput p1, p0, Landroid/support/car/Car;->mConnectionState:I

    return p1
.end method

.method static synthetic access$100(Landroid/support/car/Car;)Landroid/support/car/CarConnectionCallback;
    .locals 0

    iget-object p0, p0, Landroid/support/car/Car;->mCarConnectionCallback:Landroid/support/car/CarConnectionCallback;

    return-object p0
.end method

.method static synthetic access$200(Landroid/support/car/Car;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/Car;->tearDownCarManagers()V

    return-void
.end method

.method public static createCar(Landroid/content/Context;Landroid/support/car/CarConnectionCallback;)Landroid/support/car/Car;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/support/car/Car;->createCar(Landroid/content/Context;Landroid/support/car/CarConnectionCallback;Landroid/os/Handler;)Landroid/support/car/Car;

    move-result-object p0

    return-object p0
.end method

.method public static createCar(Landroid/content/Context;Landroid/support/car/CarConnectionCallback;Landroid/os/Handler;)Landroid/support/car/Car;
    .locals 1

    :try_start_0
    new-instance v0, Landroid/support/car/Car;

    invoke-direct {v0, p0, p1, p2}, Landroid/support/car/Car;-><init>(Landroid/content/Context;Landroid/support/car/CarConnectionCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    const-string p1, "CAR.SUPPORT.LIB.CAR"

    const-string p2, "Car failed to be created"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private loadCarServiceLoader(Ljava/lang/String;Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)Landroid/support/car/CarServiceLoader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-class v0, Landroid/support/car/CarServiceLoader;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5

    :try_start_1
    const-class v0, Landroid/content/Context;

    const-class v1, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    const-class v2, Landroid/os/Handler;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_4

    :try_start_2
    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/car/CarServiceLoader;
    :try_end_2
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    goto :goto_0

    :catch_3
    move-exception p1

    :goto_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Cannot construct CarServiceLoader, constructor failed for "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_4
    move-exception p0

    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Cannot construct CarServiceLoader, no constructor: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_5
    move-exception p0

    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Cannot find CarServiceLoader implementation:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private tearDownCarManagers()V
    .locals 3

    iget-object v0, p0, Landroid/support/car/Car;->mCarManagerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Landroid/support/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/car/CarManagerBase;

    invoke-interface {v2}, Landroid/support/car/CarManagerBase;->onCarDisconnected()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroid/support/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public connect()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget v0, p0, Landroid/support/car/Car;->mConnectionState:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput v0, p0, Landroid/support/car/Car;->mConnectionState:I

    iget-object v0, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    invoke-virtual {v0}, Landroid/support/car/CarServiceLoader;->connect()V

    monitor-exit p0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "already connected or connecting"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public disconnect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Landroid/support/car/Car;->tearDownCarManagers()V

    const/4 v0, 0x0

    iput v0, p0, Landroid/support/car/Car;->mConnectionState:I

    iget-object v0, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    invoke-virtual {v0}, Landroid/support/car/CarServiceLoader;->disconnect()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getCarConnectionType()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoader;->getCarConnectionType()I

    move-result p0

    sget-object v0, Landroid/support/car/Car;->CONNECTION_TYPES:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    :cond_0
    return p0
.end method

.method public getCarManager(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    sget-object v0, Landroid/support/car/Car;->CLASS_TO_SERVICE_NAME:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/support/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getCarManager(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object v0, p0, Landroid/support/car/Car;->mCarManagerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Landroid/support/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Landroid/support/car/Car;->mCarServiceLoader:Landroid/support/car/CarServiceLoader;

    invoke-virtual {v1, p1}, Landroid/support/car/CarServiceLoader;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    instance-of v2, v1, Landroid/support/car/CarManagerBase;

    if-eqz v2, :cond_1

    iget-object p0, p0, Landroid/support/car/Car;->mServiceMap:Ljava/util/HashMap;

    move-object v2, v1

    check-cast v2, Landroid/support/car/CarManagerBase;

    invoke-virtual {p0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isConnected()Z
    .locals 2

    monitor-enter p0

    :try_start_0
    iget v0, p0, Landroid/support/car/Car;->mConnectionState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public isConnecting()Z
    .locals 2

    monitor-enter p0

    :try_start_0
    iget v0, p0, Landroid/support/car/Car;->mConnectionState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
