.class final Lcom/google/android/apps/auto/sdk/nav/h;
.super Lcom/google/android/apps/auto/sdk/nav/state/d;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/h;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/state/d;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/apps/auto/sdk/nav/state/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/h;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/h;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;

    invoke-static {v1, p1}, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;Lcom/google/android/apps/auto/sdk/nav/state/a;)Lcom/google/android/apps/auto/sdk/nav/state/a;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/google/android/apps/auto/sdk/nav/state/a;->a()Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/h;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;

    invoke-static {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;)Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    goto :goto_0

    :cond_0
    const-string p0, "NavigationStateManager"

    const-string p1, "Received null instrument cluster config"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string p0, "NavigationStateManager"

    const-string p1, "Received null INavigationStateCallback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
