.class public final Lcom/google/android/apps/auto/sdk/service/a/f;
.super Landroid/support/car/hardware/CarSensorManager;


# instance fields
.field private final a:Lcom/google/android/gms/car/CarSensorManager;

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private c:[I

.field private d:Lcom/google/android/apps/auto/sdk/service/a/c/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/apps/auto/sdk/service/a/c/b<",
            "Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;",
            "Lcom/google/android/apps/auto/sdk/service/a/h;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/android/gms/car/CarSensorManager;)V
    .locals 1

    invoke-direct {p0}, Landroid/support/car/hardware/CarSensorManager;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->a:Lcom/google/android/gms/car/CarSensorManager;

    new-instance p1, Lcom/google/android/apps/auto/sdk/service/a/c/b;

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/g;

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/service/a/g;-><init>(Lcom/google/android/apps/auto/sdk/service/a/f;)V

    invoke-direct {p1, v0}, Lcom/google/android/apps/auto/sdk/service/a/c/b;-><init>(Lcom/google/android/apps/auto/sdk/service/a/c/d;)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->d:Lcom/google/android/apps/auto/sdk/service/a/c/b;

    return-void
.end method

.method private final a()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->b:Ljava/util/ArrayList;

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->a:Lcom/google/android/gms/car/CarSensorManager;

    invoke-interface {v0}, Lcom/google/android/gms/car/CarSensorManager;->getSupportedSensors()[I

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, v0, v2

    :try_start_1
    iget-object v4, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->b:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->b:Ljava/util/ArrayList;

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "CSL.CarSensorManagerGms"

    const-string v1, "Car Not Connected"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method


# virtual methods
.method public final addListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/service/a/f;->isSensorSupported(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->d:Lcom/google/android/apps/auto/sdk/service/a/c/b;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/google/android/apps/auto/sdk/service/a/c/b;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/apps/auto/sdk/service/a/c/a;

    move-result-object v0

    check-cast v0, Lcom/google/android/apps/auto/sdk/service/a/h;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->a:Lcom/google/android/gms/car/CarSensorManager;

    invoke-interface {v1, v0, p2, p3}, Lcom/google/android/gms/car/CarSensorManager;->registerListener(Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;II)Z

    move-result p0
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p3

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->d:Lcom/google/android/apps/auto/sdk/service/a/c/b;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Lcom/google/android/apps/auto/sdk/service/a/c/b;->b(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/apps/auto/sdk/service/a/c/a;

    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0, p3}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p0
.end method

.method public final getLatestSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->a:Lcom/google/android/gms/car/CarSensorManager;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarSensorManager;->getLatestSensorEvent(I)Lcom/google/android/gms/car/CarSensorManager$RawEventData;

    move-result-object p0

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent;

    iget v1, p0, Lcom/google/android/gms/car/CarSensorManager$RawEventData;->sensorType:I

    iget-wide v2, p0, Lcom/google/android/gms/car/CarSensorManager$RawEventData;->timeStamp:J

    iget-object v4, p0, Lcom/google/android/gms/car/CarSensorManager$RawEventData;->floatValues:[F

    iget-object v5, p0, Lcom/google/android/gms/car/CarSensorManager$RawEventData;->byteValues:[B

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJ[F[B[J)V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object p0, v0

    const-string p1, "CSL.CarSensorManagerGms"

    const-string v0, "Car Not Connected"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public final getSensorConfig(I)Landroid/support/car/hardware/CarSensorConfig;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "getSensorConfig not supported in projection"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getSupportedSensors()[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->c:[I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/a/f;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->c:[I

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->c:[I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->c:[I

    return-object p0
.end method

.method public final isSensorSupported(I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/a/f;->a()Ljava/util/List;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final onCarDisconnected()V
    .locals 2

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->d:Lcom/google/android/apps/auto/sdk/service/a/c/b;

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/c/b;->b:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/c/b;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/c/b;->a:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final removeListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->d:Lcom/google/android/apps/auto/sdk/service/a/c/b;

    invoke-virtual {v0, p1}, Lcom/google/android/apps/auto/sdk/service/a/c/b;->a(Ljava/lang/Object;)Lcom/google/android/apps/auto/sdk/service/a/c/a;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/service/a/h;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->a:Lcom/google/android/gms/car/CarSensorManager;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarSensorManager;->unregisterListener(Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;)V

    return-void
.end method

.method public final removeListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;I)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->d:Lcom/google/android/apps/auto/sdk/service/a/c/b;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/google/android/apps/auto/sdk/service/a/c/b;->b(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/apps/auto/sdk/service/a/c/a;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/service/a/h;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/f;->a:Lcom/google/android/gms/car/CarSensorManager;

    invoke-interface {p0, p1, p2}, Lcom/google/android/gms/car/CarSensorManager;->unregisterListener(Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;I)V

    return-void
.end method
