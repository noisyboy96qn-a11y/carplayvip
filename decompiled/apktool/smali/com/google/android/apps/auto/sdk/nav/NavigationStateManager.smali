.class public Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;
.super Lcom/google/android/apps/auto/sdk/nav/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/apps/auto/sdk/nav/e<",
        "Lcom/google/android/apps/auto/sdk/nav/state/c;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/nav/state/a;

.field private b:Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

.field private final c:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;

.field private final d:Lcom/google/android/apps/auto/sdk/nav/state/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/e;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->b:Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;

    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->c:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/h;

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/nav/h;-><init>(Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->d:Lcom/google/android/apps/auto/sdk/nav/state/c;

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;)Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->b:Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;Lcom/google/android/apps/auto/sdk/nav/state/a;)Lcom/google/android/apps/auto/sdk/nav/state/a;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->a:Lcom/google/android/apps/auto/sdk/nav/state/a;

    return-object p1
.end method


# virtual methods
.method final synthetic a()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->d:Lcom/google/android/apps/auto/sdk/nav/state/c;

    return-object p0
.end method

.method public getInstrumentClusterConfig()Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->b:Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public sendNavigationSummary(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->b()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :cond_2
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->a:Lcom/google/android/apps/auto/sdk/nav/state/a;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/a;->a(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public sendTurnEvent(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->b()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->c:Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->b:Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    invoke-virtual {v0, p1, v1}, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;->a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :cond_3
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;->a:Lcom/google/android/apps/auto/sdk/nav/state/a;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/a;->a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
