.class public Landroid/support/car/media/CarAudioRecordEmbedded;
.super Landroid/support/car/media/CarAudioRecord;


# instance fields
.field private final mAudioRecord:Landroid/media/AudioRecord;

.field private final mBufferSize:I

.field private final mFormat:Landroid/media/AudioFormat;


# direct methods
.method constructor <init>(Landroid/media/AudioFormat;I)V
    .locals 1

    invoke-direct {p0}, Landroid/support/car/media/CarAudioRecord;-><init>()V

    iput-object p1, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mFormat:Landroid/media/AudioFormat;

    iput p2, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mBufferSize:I

    new-instance v0, Landroid/media/AudioRecord$Builder;

    invoke-direct {v0}, Landroid/media/AudioRecord$Builder;-><init>()V

    invoke-virtual {v0, p1}, Landroid/media/AudioRecord$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioRecord$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/media/AudioRecord$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioRecord$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/AudioRecord$Builder;->build()Landroid/media/AudioRecord;

    move-result-object p1

    iput-object p1, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    return-void
.end method


# virtual methods
.method public getAudioSessionId()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result p0

    return p0
.end method

.method public getBufferSize()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mBufferSize:I

    return p0
.end method

.method public getRecordingState()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result p0

    return p0
.end method

.method public getState()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->getState()I

    move-result p0

    return p0
.end method

.method public read([BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/AudioRecord;->read([BII)I

    move-result p0

    return p0
.end method

.method public release()V
    .locals 0

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->release()V

    return-void
.end method

.method public startRecording()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->startRecording()V

    return-void
.end method

.method public stop()V
    .locals 0

    iget-object p0, p0, Landroid/support/car/media/CarAudioRecordEmbedded;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->stop()V

    return-void
.end method
