.class public interface abstract Lcom/google/android/gms/car/CarInfoManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/car/CarInfoManager$CarInfo;,
        Lcom/google/android/gms/car/CarInfoManager$CarUiInfo;
    }
.end annotation


# virtual methods
.method public abstract loadCarInfo()Lcom/google/android/gms/car/CarInfoManager$CarInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract loadCarUiInfo()Lcom/google/android/gms/car/CarInfoManager$CarUiInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method
