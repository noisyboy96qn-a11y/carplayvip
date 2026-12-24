.class final Lcom/google/android/apps/auto/sdk/service/a/h;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/service/a/c/a;
.implements Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/apps/auto/sdk/service/a/c/a<",
        "Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;",
        ">;",
        "Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;"
    }
.end annotation


# instance fields
.field private a:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

.field private b:Lcom/google/android/apps/auto/sdk/service/a/f;


# direct methods
.method public constructor <init>(Lcom/google/android/apps/auto/sdk/service/a/f;Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/service/a/h;->a:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/h;->b:Lcom/google/android/apps/auto/sdk/service/a/f;

    return-void
.end method


# virtual methods
.method public final synthetic a()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/h;->a:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    return-object p0
.end method

.method public final onSensorChanged(IJ[F[B)V
    .locals 7

    new-instance v0, Landroid/support/car/hardware/CarSensorEvent;

    const/4 v6, 0x0

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Landroid/support/car/hardware/CarSensorEvent;-><init>(IJ[F[B[J)V

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/h;->a:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/h;->b:Lcom/google/android/apps/auto/sdk/service/a/f;

    invoke-interface {p1, p0, v0}, Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;->onSensorChanged(Landroid/support/car/hardware/CarSensorManager;Landroid/support/car/hardware/CarSensorEvent;)V

    return-void
.end method
