.class public Lcom/google/android/apps/auto/sdk/service/a;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/car/CarApi;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotSupportedException;,
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation

    const-string p0, "car_1p"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Lcom/google/android/apps/auto/sdk/service/a/c;

    invoke-interface {p1, p0}, Lcom/google/android/gms/car/CarApi;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/car/CarFirstPartyManager;

    invoke-direct {p2, p0}, Lcom/google/android/apps/auto/sdk/service/a/c;-><init>(Lcom/google/android/gms/car/CarFirstPartyManager;)V

    return-object p2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
