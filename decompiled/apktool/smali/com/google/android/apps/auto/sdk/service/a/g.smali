.class final Lcom/google/android/apps/auto/sdk/service/a/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/service/a/c/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/apps/auto/sdk/service/a/c/d<",
        "Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;",
        "Lcom/google/android/apps/auto/sdk/service/a/h;",
        ">;"
    }
.end annotation


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/service/a/f;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/service/a/f;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/g;->a:Lcom/google/android/apps/auto/sdk/service/a/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic a(Ljava/lang/Object;)Lcom/google/android/apps/auto/sdk/service/a/c/a;
    .locals 1

    check-cast p1, Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/h;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/g;->a:Lcom/google/android/apps/auto/sdk/service/a/f;

    invoke-direct {v0, p0, p1}, Lcom/google/android/apps/auto/sdk/service/a/h;-><init>(Lcom/google/android/apps/auto/sdk/service/a/f;Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V

    return-object v0
.end method
