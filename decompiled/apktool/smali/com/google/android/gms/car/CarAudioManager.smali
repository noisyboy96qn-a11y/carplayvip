.class public interface abstract Lcom/google/android/gms/car/CarAudioManager;
.super Ljava/lang/Object;


# virtual methods
.method public abstract createCarAudioRecord(III)Lcom/google/android/gms/car/CarAudioRecord;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;,
            Ljava/lang/SecurityException;
        }
    .end annotation
.end method

.method public abstract getAudioRecordConfigurations(I)[Lcom/google/android/gms/car/CarAudioConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;
        }
    .end annotation
.end method

.method public abstract getAudioRecordMinBufferSize(II)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;
        }
    .end annotation
.end method

.method public abstract getAudioRecordStreams()[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getAudioTrackConfigurations(I)[Lcom/google/android/gms/car/CarAudioConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;
        }
    .end annotation
.end method

.method public abstract getAudioTrackMinBufferSize(II)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;
        }
    .end annotation
.end method

.method public abstract getAudioTrackStreams()[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getCarAudioTrack(III)Lcom/google/android/gms/car/CarAudioTrack;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract isAudioRecordStreamSupported(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isAudioTrackStreamSupported(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract waitForPlayback(J)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract waitForSilence(J)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method
