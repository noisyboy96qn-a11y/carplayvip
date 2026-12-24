.class public Landroid/support/car/media/CarAudioManagerEmbedded;
.super Landroid/support/car/media/CarAudioManager;


# static fields
.field private static final AUDIO_RECORD_FORMAT:Landroid/media/AudioFormat;

.field private static final MAX_BUFFER_SIZE_BYTE:I = 0x80000

.field private static final SAMPLING_RATE:I = 0x3e80


# instance fields
.field private final mManager:Landroid/car/media/CarAudioManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/media/AudioFormat$Builder;

    invoke-direct {v0}, Landroid/media/AudioFormat$Builder;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    const/16 v1, 0x3e80

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    sput-object v0, Landroid/support/car/media/CarAudioManagerEmbedded;->AUDIO_RECORD_FORMAT:Landroid/media/AudioFormat;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/media/CarAudioManager;-><init>()V

    check-cast p1, Landroid/car/media/CarAudioManager;

    iput-object p1, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    return-void
.end method


# virtual methods
.method public abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;)V
    .locals 0

    iget-object p0, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/media/CarAudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;)V

    return-void
.end method

.method public createCarAudioRecord(I)Landroid/support/car/media/CarAudioRecord;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/support/car/media/CarAudioManagerEmbedded;->getAudioRecordMinBufferSize()I

    move-result v0

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Landroid/support/car/media/CarAudioManagerEmbedded;->getAudioRecordMaxBufferSize()I

    move-result p0

    if-gt p1, p0, :cond_0

    new-instance p0, Landroid/support/car/media/CarAudioRecordEmbedded;

    sget-object v0, Landroid/support/car/media/CarAudioManagerEmbedded;->AUDIO_RECORD_FORMAT:Landroid/media/AudioFormat;

    invoke-direct {p0, v0, p1}, Landroid/support/car/media/CarAudioRecordEmbedded;-><init>(Landroid/media/AudioFormat;I)V

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Bad bufferSize value"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAudioAttributesForCarUsage(I)Landroid/media/AudioAttributes;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    invoke-virtual {p0, p1}, Landroid/car/media/CarAudioManager;->getAudioAttributesForCarUsage(I)Landroid/media/AudioAttributes;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public getAudioRecordAudioFormat()Landroid/media/AudioFormat;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    sget-object p0, Landroid/support/car/media/CarAudioManagerEmbedded;->AUDIO_RECORD_FORMAT:Landroid/media/AudioFormat;

    return-object p0
.end method

.method public getAudioRecordMaxBufferSize()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/support/car/media/CarAudioManagerEmbedded;->getAudioRecordMinBufferSize()I

    move-result p0

    const/high16 v0, 0x80000

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public getAudioRecordMinBufferSize()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    sget-object p0, Landroid/support/car/media/CarAudioManagerEmbedded;->AUDIO_RECORD_FORMAT:Landroid/media/AudioFormat;

    invoke-virtual {p0}, Landroid/media/AudioFormat;->getChannelMask()I

    move-result v0

    invoke-virtual {p0}, Landroid/media/AudioFormat;->getEncoding()I

    move-result p0

    const/16 v1, 0x3e80

    invoke-static {v1, v0, p0}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result p0

    return p0
.end method

.method public isAudioRecordSupported()Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x1

    return p0
.end method

.method public isMediaMuted()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->isMediaMuted()Z

    move-result p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/car/media/CarAudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;II)I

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

.method public requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;II)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/car/media/CarAudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;II)I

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

.method public setMediaMute(Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/media/CarAudioManagerEmbedded;->mManager:Landroid/car/media/CarAudioManager;

    invoke-virtual {p0, p1}, Landroid/car/media/CarAudioManager;->setMediaMute(Z)Z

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
