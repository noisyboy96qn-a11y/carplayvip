.class public abstract Landroid/support/car/content/pm/CarPackageManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/car/CarManagerBase;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract isActivityAllowedWhileDriving(Ljava/lang/String;Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isServiceAllowedWhileDriving(Ljava/lang/String;Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method
