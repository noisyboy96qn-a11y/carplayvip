.class final Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;
.super Ljava/lang/Object;
.source "VoiceCuePlayer.java"

# interfaces
.implements Lcom/otonoj1301/ytcar/voice/VoiceCue;


# static fields
.field static final SAMPLE_RATE:I = 0x5dc0


# instance fields
.field private final main:Landroid/os/Handler;

.field private playing:Landroid/media/AudioTrack;


# direct methods
.method public static synthetic $r8$lambda$DuUUcA83e5wIC9eGijt8H1qDPt8(Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;Landroid/media/AudioTrack;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->lambda$play$0(Landroid/media/AudioTrack;)V

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->main:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$play$0(Landroid/media/AudioTrack;)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->playing:Landroid/media/AudioTrack;

    if-ne v0, p1, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->releaseCurrent()V

    :cond_0
    return-void
.end method

.method private static note(DDDDDD)D
    .locals 2

    sub-double/2addr p0, p2

    const-wide/16 p2, 0x0

    cmpg-double v0, p0, p2

    if-ltz v0, :cond_1

    cmpl-double v0, p0, p4

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    div-double p2, p0, p4

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p2, v0

    .line 70
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    const-wide v0, 0x3fe70a3d70a3d70aL    # 0.72

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p2

    mul-double v0, p6, p0

    sub-double/2addr p8, p6

    mul-double/2addr p8, p0

    mul-double/2addr p8, p0

    const-wide/high16 p0, 0x4000000000000000L    # 2.0

    mul-double/2addr p4, p0

    div-double/2addr p8, p4

    add-double/2addr v0, p8

    const-wide p4, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v0, p4

    .line 73
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p4

    mul-double/2addr v0, p0

    const-wide p0, 0x3fd6666666666666L    # 0.35

    add-double/2addr v0, p0

    .line 74
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    const-wide p6, 0x3fbeb851eb851eb8L    # 0.12

    mul-double/2addr p0, p6

    add-double/2addr p4, p0

    mul-double/2addr p4, p2

    mul-double/2addr p4, p10

    return-wide p4

    :cond_1
    :goto_0
    return-wide p2
.end method

.method private play([S)V
    .locals 7

    .line 19
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->releaseCurrent()V

    .line 21
    :try_start_0
    new-instance v0, Landroid/media/AudioTrack$Builder;

    invoke-direct {v0}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v2, 0x10

    .line 23
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    const/4 v2, 0x4

    .line 24
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 25
    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 22
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    new-instance v1, Landroid/media/AudioFormat$Builder;

    invoke-direct {v1}, Landroid/media/AudioFormat$Builder;-><init>()V

    const/4 v3, 0x2

    .line 27
    invoke-virtual {v1, v3}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    const/16 v4, 0x5dc0

    .line 28
    invoke-virtual {v1, v4}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 29
    invoke-virtual {v1, v2}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 30
    invoke-virtual {v1}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v1

    .line 26
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    array-length v1, p1

    mul-int/2addr v1, v3

    .line 31
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 32
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    .line 33
    invoke-virtual {v0}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v0

    .line 34
    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Landroid/media/AudioTrack;->write([SII)I

    move-result v1

    array-length v2, p1

    if-eq v1, v2, :cond_0

    .line 35
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    return-void

    :cond_0
    const v1, 0x3ed70a3d    # 0.42f

    .line 38
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->setVolume(F)I

    .line 39
    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->playing:Landroid/media/AudioTrack;

    .line 40
    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    .line 41
    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->main:Landroid/os/Handler;

    new-instance v2, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;Landroid/media/AudioTrack;)V

    array-length p1, p1

    int-to-long v3, p1

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x5dc0

    div-long/2addr v3, v5

    const-wide/16 v5, 0x50

    add-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 46
    :catch_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->releaseCurrent()V

    return-void
.end method

.method private releaseCurrent()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->playing:Landroid/media/AudioTrack;

    const/4 v1, 0x0

    .line 80
    iput-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->playing:Landroid/media/AudioTrack;

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    :catch_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    return-void
.end method

.method static samples(Z)[S
    .locals 19

    if-eqz p0, :cond_0

    const-wide v0, 0x3fceb851eb851eb8L    # 0.24

    goto :goto_0

    :cond_0
    const-wide v0, 0x3fcc28f5c28f5c29L    # 0.22

    :goto_0
    const-wide v2, 0x40d7700000000000L    # 24000.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 52
    new-array v1, v0, [S

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_2

    int-to-double v5, v4

    div-double v7, v5, v2

    if-eqz p0, :cond_1

    const-wide v15, 0x4089a00000000000L    # 820.0

    const-wide v17, 0x3fe70a3d70a3d70aL    # 0.72

    const-wide/16 v9, 0x0

    const-wide v11, 0x3fc28f5c28f5c28fL    # 0.145

    const-wide v13, 0x4083600000000000L    # 620.0

    .line 56
    invoke-static/range {v7 .. v18}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->note(DDDDDD)D

    move-result-wide v5

    const-wide v15, 0x4090e00000000000L    # 1080.0

    const-wide v17, 0x3fea3d70a3d70a3dL    # 0.82

    const-wide v9, 0x3fb3333333333333L    # 0.075

    const-wide v11, 0x3fc51eb851eb851fL    # 0.165

    const-wide v13, 0x4089a00000000000L    # 820.0

    .line 57
    invoke-static/range {v7 .. v18}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->note(DDDDDD)D

    move-result-wide v7

    goto :goto_2

    :cond_1
    const-wide v15, 0x4088600000000000L    # 780.0

    const-wide v17, 0x3fe851eb851eb852L    # 0.76

    const-wide/16 v9, 0x0

    const-wide v11, 0x3fc147ae147ae148L    # 0.135

    const-wide v13, 0x408ea00000000000L    # 980.0

    .line 58
    invoke-static/range {v7 .. v18}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->note(DDDDDD)D

    move-result-wide v5

    const-wide v15, 0x4081800000000000L    # 560.0

    const-wide v17, 0x3fea3d70a3d70a3dL    # 0.82

    const-wide v9, 0x3fb1eb851eb851ecL    # 0.07

    const-wide v11, 0x3fc3333333333333L    # 0.15

    const-wide v13, 0x4086800000000000L    # 720.0

    .line 59
    invoke-static/range {v7 .. v18}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->note(DDDDDD)D

    move-result-wide v7

    :goto_2
    add-double/2addr v5, v7

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    .line 60
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    const-wide v7, 0x40c3880000000000L    # 10000.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    int-to-short v5, v5

    aput-short v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_2
    return-object v1
.end method


# virtual methods
.method public finish()V
    .locals 0

    return-void
.end method

.method public release()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 88
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->releaseCurrent()V

    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method
