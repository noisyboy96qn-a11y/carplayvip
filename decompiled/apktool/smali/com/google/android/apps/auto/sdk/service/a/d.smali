.class final Lcom/google/android/apps/auto/sdk/service/a/d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/car/CarFirstPartyManager$ScreenshotResultCallback;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/d;->a:Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onScreeshotResult(Landroid/graphics/Bitmap;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/d;->a:Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;->onScreenshotResult(Landroid/graphics/Bitmap;)V

    return-void
.end method
