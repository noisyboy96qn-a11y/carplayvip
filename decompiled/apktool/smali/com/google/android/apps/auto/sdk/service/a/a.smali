.class public final Lcom/google/android/apps/auto/sdk/service/a/a;
.super Landroid/support/car/CarAppFocusManager;


# instance fields
.field private a:Lcom/google/android/gms/car/CarMessageManager;

.field private b:Lcom/google/android/apps/auto/sdk/service/a/b;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/car/CarMessageManager;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/CarAppFocusManager;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->a:Lcom/google/android/gms/car/CarMessageManager;

    new-instance p1, Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-direct {p1, p0}, Lcom/google/android/apps/auto/sdk/service/a/b;-><init>(Lcom/google/android/apps/auto/sdk/service/a/a;)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->a:Lcom/google/android/gms/car/CarMessageManager;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarMessageManager;->registerMessageListener(Lcom/google/android/gms/car/CarMessageManager$CarMessageListener;)V

    return-void
.end method

.method protected static a(I)I
    .locals 2

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Unknown category "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CarAppFocusManagerGms"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "invalid category type"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method private final a(IZ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->a:Lcom/google/android/gms/car/CarMessageManager;

    const-string v0, "invalid category"

    const-string v1, "CarAppFocusManagerGms"

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const/16 p2, 0x1b

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p2, "Unknown appType "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    const/4 v3, 0x0

    if-eqz p1, :cond_4

    if-ne p1, v2, :cond_3

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const/16 p2, 0x1c

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p2, "Unknown category "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    if-nez p2, :cond_5

    const/4 v2, 0x2

    :cond_5
    :goto_1
    invoke-interface {p0, p1, v3, v2}, Lcom/google/android/gms/car/CarMessageManager;->sendIntegerMessage(III)V

    return-void
.end method

.method private static b(I)I
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Unknown appType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CarAppFocusManagerGms"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "invalid app type"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return v0
.end method


# virtual methods
.method public final abandonAppFocus(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V
    .locals 4

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {v1, p1}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/google/android/apps/auto/sdk/service/a/a;->a(IZ)V

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->a:Lcom/google/android/gms/car/CarMessageManager;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/google/android/gms/car/CarMessageManager;->releaseCategory(I)V
    :try_end_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "CarAppFocusManagerGms"

    const-string v3, "Abandoned app focus but caller isn\'t the owner.  Ignoring."

    :goto_1
    invoke-static {v2, v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v1

    const-string v2, "CarAppFocusManagerGms"

    const-string v3, "Abandoned app focus but car is not connected"

    goto :goto_1

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public final abandonAppFocus(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V
    .locals 2

    invoke-static {p2}, Lcom/google/android/apps/auto/sdk/service/a/a;->b(I)I

    move-result p2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {v1, p2}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(I)Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    move-result-object v1

    if-ne v1, p1, :cond_0

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {v1, p2, p1}, Lcom/google/android/apps/auto/sdk/service/a/b;->b(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    :try_start_1
    invoke-direct {p0, p2, p1}, Lcom/google/android/apps/auto/sdk/service/a/a;->a(IZ)V

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->a:Lcom/google/android/gms/car/CarMessageManager;

    invoke-interface {p0, p2}, Lcom/google/android/gms/car/CarMessageManager;->releaseCategory(I)V
    :try_end_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_2
    const-string p1, "CarAppFocusManagerGms"

    const-string p2, "Abandoned app focus but caller isn\'t the owner.  Ignoring."

    :goto_0
    invoke-static {p1, p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :catch_1
    move-exception p0

    const-string p1, "CarAppFocusManagerGms"

    const-string p2, "Abandoned app focus but car is not connected"

    goto :goto_0

    :cond_0
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public final addFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-static {p2}, Lcom/google/android/apps/auto/sdk/service/a/a;->b(I)I

    move-result p2

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {p0, p2, p1}, Lcom/google/android/apps/auto/sdk/service/a/b;->b(ILandroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V

    return-void
.end method

.method public final isOwningFocus(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/google/android/apps/auto/sdk/service/a/a;->b(I)I

    move-result p1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {p0, p2, p1}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)Z

    move-result p0

    return p0
.end method

.method public final onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public final removeFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V

    return-void
.end method

.method public final removeFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .locals 0

    invoke-static {p2}, Lcom/google/android/apps/auto/sdk/service/a/a;->b(I)I

    move-result p2

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {p0, p2, p1}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(ILandroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V

    return-void
.end method

.method public final requestAppFocus(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/SecurityException;,
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    if-eqz p2, :cond_3

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    monitor-enter v0

    :try_start_0
    invoke-static {p1}, Lcom/google/android/apps/auto/sdk/service/a/a;->b(I)I

    move-result v1

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {v2, v1}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(I)Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    move-result-object v2

    const/4 v3, 0x1

    if-ne v2, p2, :cond_0

    monitor-exit v0

    return v3

    :cond_0
    if-eqz v2, :cond_1

    invoke-interface {v2, p0, p1}, Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;->onAppFocusOwnershipLost(Landroid/support/car/CarAppFocusManager;I)V

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {p0, v1, p2}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :cond_1
    :try_start_1
    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->a:Lcom/google/android/gms/car/CarMessageManager;

    invoke-interface {v2, v1}, Lcom/google/android/gms/car/CarMessageManager;->acquireCategory(I)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v4, p0, Lcom/google/android/apps/auto/sdk/service/a/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b;

    invoke-virtual {v4, v1, p2}, Lcom/google/android/apps/auto/sdk/service/a/b;->a(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V

    invoke-direct {p0, v1, v3}, Lcom/google/android/apps/auto/sdk/service/a/a;->a(IZ)V

    invoke-interface {p2, p0, p1}, Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;->onAppFocusOwnershipGranted(Landroid/support/car/CarAppFocusManager;I)V
    :try_end_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :try_start_2
    monitor-exit v0

    return v2

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null listener"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
