.class public Landroid/support/car/hardware/CarSensorManagerEmbedded;
.super Landroid/support/car/hardware/CarSensorManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CarSensorsProxy"


# instance fields
.field private final mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

.field private final mListeners:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final mManager:Landroid/car/hardware/CarSensorManager;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Landroid/support/car/hardware/CarSensorManager;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mListeners:Ljava/util/LinkedList;

    check-cast p1, Landroid/car/hardware/CarSensorManager;

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    new-instance p1, Landroid/support/car/hardware/CarSensorsProxy;

    invoke-direct {p1, p0, p2}, Landroid/support/car/hardware/CarSensorsProxy;-><init>(Landroid/support/car/hardware/CarSensorManager;Landroid/content/Context;)V

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/CarSensorEvent;)Landroid/support/car/hardware/CarSensorEvent;
    .locals 0

    invoke-static {p0}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->convert(Landroid/car/hardware/CarSensorEvent;)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object p0

    return-object p0
.end method

.method private static convert(Landroid/car/hardware/CarSensorConfig;)Landroid/support/car/hardware/CarSensorConfig;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Landroid/support/car/hardware/CarSensorConfig;

    invoke-virtual {p0}, Landroid/car/hardware/CarSensorConfig;->getType()I

    move-result v1

    invoke-virtual {p0}, Landroid/car/hardware/CarSensorConfig;->getBundle()Landroid/os/Bundle;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/support/car/hardware/CarSensorConfig;-><init>(ILandroid/os/Bundle;)V

    return-object v0
.end method

.method private static convert(Landroid/car/hardware/CarSensorEvent;)Landroid/support/car/hardware/CarSensorEvent;
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Landroid/support/car/hardware/CarSensorEvent;

    iget v1, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    iget-wide v2, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iget-object v4, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    iget-object v5, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    iget-object v6, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    invoke-direct/range {v0 .. v6}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJ[F[I[J)V

    return-object v0
.end method

.method private findListenerLocked(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;
    .locals 2

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;

    iget-object v1, v0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->listener:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private isSensorProxied(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {v0, p1}, Landroid/car/hardware/CarSensorManager;->isSensorSupported(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->isSensorSupported(I)Z

    move-result p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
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


# virtual methods
.method public addListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-direct {p0, p2}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->isSensorProxied(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {p0, p1, p2, p3}, Landroid/support/car/hardware/CarSensorsProxy;->registerSensorListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z

    move-result p0

    return p0

    :cond_0
    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->findListenerLocked(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;

    invoke-direct {v0, p1, p2, p0}, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;-><init>(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;ILandroid/support/car/hardware/CarSensorManager;)V

    iget-object p1, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    iget-object p1, v0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->sensors:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {p0, v0, p2, p3}, Landroid/car/hardware/CarSensorManager;->registerListener(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z

    move-result p0
    :try_end_1
    .catch Landroid/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public getLatestSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->isSensorProxied(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->getLatestSensorEvent(I)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object p0

    return-object p0

    :cond_0
    :try_start_0
    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {p0, p1}, Landroid/car/hardware/CarSensorManager;->getLatestSensorEvent(I)Landroid/car/hardware/CarSensorEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->convert(Landroid/car/hardware/CarSensorEvent;)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public getSensorConfig(I)Landroid/support/car/hardware/CarSensorConfig;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {p0, p1}, Landroid/car/hardware/CarSensorManager;->getSensorConfig(I)Landroid/car/hardware/CarSensorConfig;

    move-result-object p0

    invoke-static {p0}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->convert(Landroid/car/hardware/CarSensorConfig;)Landroid/support/car/hardware/CarSensorConfig;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public getSupportedSensors()[I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {v1}, Landroid/car/hardware/CarSensorManager;->getSupportedSensors()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget v5, v1, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {p0}, Landroid/support/car/hardware/CarSensorsProxy;->getSupportedSensors()[I

    move-result-object p0

    array-length v1, p0

    :goto_1
    if-ge v3, v1, :cond_1

    aget v2, p0, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-static {v0}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public isSensorSupported(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {v0, p1}, Landroid/car/hardware/CarSensorManager;->isSensorSupported(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {p0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->isSensorSupported(I)Z

    move-result p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public removeListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V
    .locals 1

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {v0, p1}, Landroid/support/car/hardware/CarSensorsProxy;->unregisterSensorListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V

    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->findListenerLocked(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;

    move-result-object p1

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {p0, p1}, Landroid/car/hardware/CarSensorManager;->unregisterListener(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public removeListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;I)V
    .locals 2

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mCarSensorsProxy:Landroid/support/car/hardware/CarSensorsProxy;

    invoke-virtual {v0, p1, p2}, Landroid/support/car/hardware/CarSensorsProxy;->unregisterSensorListener(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;I)V

    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->findListenerLocked(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;

    move-result-object p1

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    iget-object v0, p1, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->sensors:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    iget-object v0, p1, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->sensors:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded;->mManager:Landroid/car/hardware/CarSensorManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/hardware/CarSensorManager;->unregisterListener(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;I)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
