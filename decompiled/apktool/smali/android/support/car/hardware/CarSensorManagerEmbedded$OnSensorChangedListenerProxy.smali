.class Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/hardware/CarSensorManagerEmbedded;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OnSensorChangedListenerProxy"
.end annotation


# instance fields
.field public final listener:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

.field public final manager:Landroid/support/car/hardware/CarSensorManager;

.field public final sensors:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;ILandroid/support/car/hardware/CarSensorManager;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->sensors:Ljava/util/Set;

    iput-object p1, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->listener:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iput-object p3, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->manager:Landroid/support/car/hardware/CarSensorManager;

    return-void
.end method


# virtual methods
.method public onSensorChanged(Landroid/car/hardware/CarSensorEvent;)V
    .locals 1

    invoke-static {p1}, Landroid/support/car/hardware/CarSensorManagerEmbedded;->access$000(Landroid/car/hardware/CarSensorEvent;)Landroid/support/car/hardware/CarSensorEvent;

    move-result-object p1

    iget-object v0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->listener:Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;

    iget-object p0, p0, Landroid/support/car/hardware/CarSensorManagerEmbedded$OnSensorChangedListenerProxy;->manager:Landroid/support/car/hardware/CarSensorManager;

    invoke-interface {v0, p0, p1}, Landroid/support/car/hardware/CarSensorManager$OnSensorChangedListener;->onSensorChanged(Landroid/support/car/hardware/CarSensorManager;Landroid/support/car/hardware/CarSensorEvent;)V

    return-void
.end method
