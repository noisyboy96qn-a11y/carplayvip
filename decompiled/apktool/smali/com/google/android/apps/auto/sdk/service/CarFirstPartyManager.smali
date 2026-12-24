.class public interface abstract Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;
    }
.end annotation


# static fields
.field public static final SERVICE_NAME:Ljava/lang/String; = "car_1p"


# virtual methods
.method public abstract captureScreenshot(Lcom/google/android/apps/auto/sdk/service/CarFirstPartyManager$ScreenshotResultCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract startCarActivity(Landroid/content/Intent;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method
