.class public interface abstract Lcom/google/android/gms/car/CarAudioRecord;
.super Ljava/lang/Object;


# virtual methods
.method public abstract getBufferSize()I
.end method

.method public abstract getConfigurationIndex()I
.end method

.method public abstract getRecordingState()I
.end method

.method public abstract getState()I
.end method

.method public abstract getStreamType()I
.end method

.method public abstract read([BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract release()V
.end method

.method public abstract startRecording()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract stop()V
.end method
