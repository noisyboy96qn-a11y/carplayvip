.class final Lcom/google/android/apps/auto/sdk/service/a/b/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/car/CarNavigationStatusManager$CarNavigationStatusListener;


# instance fields
.field a:Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;

.field b:Landroid/support/car/navigation/CarNavigationInstrumentCluster;

.field c:Lcom/google/android/apps/auto/sdk/service/a/b/a;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/service/a/b/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->c:Lcom/google/android/apps/auto/sdk/service/a/b/a;

    return-void
.end method


# virtual methods
.method public final onStart(IIIII)V
    .locals 1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    invoke-static {p1, p3, p4, p5}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->createCustomImageCluster(IIII)Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->createCluster(I)Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->b:Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    iget-object p2, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->a:Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;

    if-eqz p2, :cond_1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->c:Lcom/google/android/apps/auto/sdk/service/a/b/a;

    invoke-interface {p2, p0, p1}, Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;->onInstrumentClusterStarted(Landroid/support/car/navigation/CarNavigationStatusManager;Landroid/support/car/navigation/CarNavigationInstrumentCluster;)V

    :cond_1
    return-void
.end method

.method public final onStop()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->a:Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->c:Lcom/google/android/apps/auto/sdk/service/a/b/a;

    invoke-interface {v0, p0}, Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;->onInstrumentClusterStopped(Landroid/support/car/navigation/CarNavigationStatusManager;)V

    :cond_0
    return-void
.end method
