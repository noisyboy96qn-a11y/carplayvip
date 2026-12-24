.class public Landroid/support/car/content/pm/CarPackageManagerEmbedded;
.super Landroid/support/car/content/pm/CarPackageManager;


# instance fields
.field private final mManager:Landroid/car/content/pm/CarPackageManager;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/content/pm/CarPackageManager;-><init>()V

    check-cast p1, Landroid/car/content/pm/CarPackageManager;

    iput-object p1, p0, Landroid/support/car/content/pm/CarPackageManagerEmbedded;->mManager:Landroid/car/content/pm/CarPackageManager;

    return-void
.end method


# virtual methods
.method public getManager()Landroid/car/content/pm/CarPackageManager;
    .locals 0

    iget-object p0, p0, Landroid/support/car/content/pm/CarPackageManagerEmbedded;->mManager:Landroid/car/content/pm/CarPackageManager;

    return-object p0
.end method

.method public isActivityAllowedWhileDriving(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/content/pm/CarPackageManagerEmbedded;->mManager:Landroid/car/content/pm/CarPackageManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/content/pm/CarPackageManager;->isActivityAllowedWhileDriving(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public isServiceAllowedWhileDriving(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/content/pm/CarPackageManagerEmbedded;->mManager:Landroid/car/content/pm/CarPackageManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/content/pm/CarPackageManager;->isServiceAllowedWhileDriving(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method
