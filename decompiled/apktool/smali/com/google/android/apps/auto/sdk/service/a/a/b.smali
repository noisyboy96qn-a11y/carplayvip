.class public final Lcom/google/android/apps/auto/sdk/service/a/a/b;
.super Landroid/support/car/media/CarAudioRecord;


# instance fields
.field private a:Lcom/google/android/gms/car/CarAudioRecord;


# direct methods
.method constructor <init>(Lcom/google/android/gms/car/CarAudioRecord;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/media/CarAudioRecord;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    return-void
.end method


# virtual methods
.method public final getAudioSessionId()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getBufferSize()I
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarAudioRecord;->getBufferSize()I

    move-result p0

    return p0
.end method

.method public final getRecordingState()I
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarAudioRecord;->getRecordingState()I

    move-result p0

    return p0
.end method

.method public final getState()I
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarAudioRecord;->getState()I

    move-result p0

    return p0
.end method

.method public final read([BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0, p1, p2, p3}, Lcom/google/android/gms/car/CarAudioRecord;->read([BII)I

    move-result p0
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public final release()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarAudioRecord;->release()V

    return-void
.end method

.method public final startRecording()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarAudioRecord;->startRecording()V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public final stop()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/b;->a:Lcom/google/android/gms/car/CarAudioRecord;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarAudioRecord;->stop()V

    return-void
.end method
