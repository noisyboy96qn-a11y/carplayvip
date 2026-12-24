.class public abstract Landroid/support/car/media/CarAudioManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/car/CarManagerBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/media/CarAudioManager$CarAudioUsage;
    }
.end annotation


# static fields
.field public static final CAR_AUDIO_USAGE_ALARM:I = 0x6

.field public static final CAR_AUDIO_USAGE_DEFAULT:I = 0x0

.field public static final CAR_AUDIO_USAGE_MAX:I = 0x9

.field public static final CAR_AUDIO_USAGE_MUSIC:I = 0x1

.field public static final CAR_AUDIO_USAGE_NAVIGATION_GUIDANCE:I = 0x3

.field public static final CAR_AUDIO_USAGE_NOTIFICATION:I = 0x7

.field public static final CAR_AUDIO_USAGE_RADIO:I = 0x2

.field public static final CAR_AUDIO_USAGE_SYSTEM_SAFETY_ALERT:I = 0x9

.field public static final CAR_AUDIO_USAGE_SYSTEM_SOUND:I = 0x8

.field public static final CAR_AUDIO_USAGE_VOICE_CALL:I = 0x4

.field public static final CAR_AUDIO_USAGE_VOICE_COMMAND:I = 0x5


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;)V
.end method

.method public abstract createCarAudioRecord(I)Landroid/support/car/media/CarAudioRecord;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getAudioAttributesForCarUsage(I)Landroid/media/AudioAttributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getAudioRecordAudioFormat()Landroid/media/AudioFormat;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getAudioRecordMaxBufferSize()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getAudioRecordMinBufferSize()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isAudioRecordSupported()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isMediaMuted()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;II)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract setMediaMute(Z)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method
