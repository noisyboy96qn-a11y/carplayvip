.class public interface abstract Lcom/google/android/gms/car/CarSensorManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;,
        Lcom/google/android/gms/car/CarSensorManager$RawEventData;
    }
.end annotation


# virtual methods
.method public abstract getEvConnectorTypes()[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getFuelTypes()[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getLatestSensorEvent(I)Lcom/google/android/gms/car/CarSensorManager$RawEventData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getLocationCharacterization()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getSupportedSensors()[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isSensorSupported(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract registerListener(Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;II)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract unregisterListener(Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;)V
.end method

.method public abstract unregisterListener(Lcom/google/android/gms/car/CarSensorManager$CarSensorEventListener;I)V
.end method
