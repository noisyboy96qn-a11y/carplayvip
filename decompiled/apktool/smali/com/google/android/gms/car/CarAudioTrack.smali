.class public abstract Lcom/google/android/gms/car/CarAudioTrack;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/car/CarAudioTrack$PlaybackNotificationListener;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field protected final mAudioManager:Lcom/google/android/gms/car/CarAudioManager;

.field protected final mBufferSize:I

.field protected final mConfigurationIndex:I

.field protected final mMinBufferSize:I

.field protected final mStreamType:I


# direct methods
.method protected constructor <init>(Lcom/google/android/gms/car/CarAudioManager;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Lcom/google/android/gms/car/CarNotSupportedException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/car/CarAudioTrack;->mAudioManager:Lcom/google/android/gms/car/CarAudioManager;

    iput p2, p0, Lcom/google/android/gms/car/CarAudioTrack;->mStreamType:I

    iput p3, p0, Lcom/google/android/gms/car/CarAudioTrack;->mConfigurationIndex:I

    iput p4, p0, Lcom/google/android/gms/car/CarAudioTrack;->mBufferSize:I

    iput p5, p0, Lcom/google/android/gms/car/CarAudioTrack;->mMinBufferSize:I

    return-void
.end method


# virtual methods
.method public abstract flush()V
.end method

.method public getBufferSize()I
    .locals 0

    iget p0, p0, Lcom/google/android/gms/car/CarAudioTrack;->mBufferSize:I

    return p0
.end method

.method public getConfigurationIndex()I
    .locals 0

    iget p0, p0, Lcom/google/android/gms/car/CarAudioTrack;->mConfigurationIndex:I

    return p0
.end method

.method public abstract getPlayState()I
.end method

.method public getStreamType()I
    .locals 0

    iget p0, p0, Lcom/google/android/gms/car/CarAudioTrack;->mStreamType:I

    return p0
.end method

.method public abstract pause()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract play()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation
.end method

.method public abstract release()V
.end method

.method public abstract setPlaybackNotificationListener(Lcom/google/android/gms/car/CarAudioTrack$PlaybackNotificationListener;)V
.end method

.method public abstract setPositionNotificationPeriod(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract stop()V
.end method

.method public abstract write([BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation
.end method
