.class public Landroid/support/car/CarAppFocusManagerEmbedded;
.super Landroid/support/car/CarAppFocusManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;,
        Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;
    }
.end annotation


# instance fields
.field private final mChangeListeners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;",
            "Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final mManager:Landroid/car/CarAppFocusManager;

.field private final mOwnershipCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;",
            "Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Landroid/support/car/CarAppFocusManager;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mChangeListeners:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mOwnershipCallbacks:Ljava/util/Map;

    check-cast p1, Landroid/car/CarAppFocusManager;

    iput-object p1, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    return-void
.end method


# virtual methods
.method public abandonAppFocus(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V
    .locals 1

    if-eqz p1, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mOwnershipCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, p1}, Landroid/car/CarAppFocusManager;->abandonAppFocus(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null listener"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abandonAppFocus(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V
    .locals 1

    if-eqz p1, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mOwnershipCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/CarAppFocusManager;->abandonAppFocus(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null listener"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    if-eqz p1, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mChangeListeners:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;

    if-nez v0, :cond_0

    new-instance v0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;

    invoke-direct {v0, p0, p1}, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;-><init>(Landroid/support/car/CarAppFocusManager;Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V

    iget-object v1, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mChangeListeners:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, v0, p2}, Landroid/car/CarAppFocusManager;->addFocusListener(Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    :try_end_1
    .catch Landroid/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null listener"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isOwningFocus(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mOwnershipCallbacks:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;

    if-nez p2, :cond_0

    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, p2, p1}, Landroid/car/CarAppFocusManager;->isOwningFocus(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)Z

    move-result p0
    :try_end_1
    .catch Landroid/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public removeFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mChangeListeners:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, p1}, Landroid/car/CarAppFocusManager;->removeFocusListener(Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public removeFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mChangeListeners:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/CarAppFocusManager;->removeFocusListener(Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;I)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public requestAppFocus(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/SecurityException;,
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    if-eqz p2, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mOwnershipCallbacks:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;

    if-nez v0, :cond_0

    new-instance v0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;

    invoke-direct {v0, p0, p2}, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;-><init>(Landroid/support/car/CarAppFocusManager;Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V

    iget-object v1, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mOwnershipCallbacks:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded;->mManager:Landroid/car/CarAppFocusManager;

    invoke-virtual {p0, p1, v0}, Landroid/car/CarAppFocusManager;->requestAppFocus(ILandroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)I

    move-result p0
    :try_end_1
    .catch Landroid/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null listener"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
