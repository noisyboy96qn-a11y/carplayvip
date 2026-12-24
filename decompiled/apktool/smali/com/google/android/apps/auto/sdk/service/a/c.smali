.class public final Lcom/google/android/apps/auto/sdk/service/a/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager;


# instance fields
.field private final a:Lcom/google/android/gms/car/CarFirstPartyManager;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/car/CarFirstPartyManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/c;->a:Lcom/google/android/gms/car/CarFirstPartyManager;

    return-void
.end method


# virtual methods
.method public final captureScreenshot(Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/c;->a:Lcom/google/android/gms/car/CarFirstPartyManager;

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/d;

    invoke-direct {v0, p1}, Lcom/google/android/apps/auto/sdk/service/a/d;-><init>(Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;)V

    invoke-interface {p0, v0}, Lcom/google/android/gms/car/CarFirstPartyManager;->captureScreenshot(Lcom/google/android/gms/car/CarFirstPartyManager$ScreenshotResultCallback;)V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public final startCarActivity(Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/c;->a:Lcom/google/android/gms/car/CarFirstPartyManager;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarFirstPartyManager;->startCarActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method
