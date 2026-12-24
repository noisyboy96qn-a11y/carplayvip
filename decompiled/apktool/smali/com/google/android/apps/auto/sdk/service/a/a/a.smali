.class public final Lcom/google/android/apps/auto/sdk/service/a/a/a;
.super Landroid/support/car/media/CarAudioManager;


# static fields
.field private static final c:Landroid/media/AudioFormat;


# instance fields
.field private final a:Landroid/media/AudioManager;

.field private final b:Lcom/google/android/gms/car/CarAudioManager;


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

    sput-object v0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->c:Landroid/media/AudioFormat;

    return-void
.end method

.method public constructor <init>(Landroid/media/AudioManager;Lcom/google/android/gms/car/CarAudioManager;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/media/CarAudioManager;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a:Landroid/media/AudioManager;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->b:Lcom/google/android/gms/car/CarAudioManager;

    return-void
.end method

.method private static a(II)Landroid/media/AudioAttributes;
    .locals 1

    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v0, p0}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a:Landroid/media/AudioManager;

    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    return-void
.end method

.method public final createCarAudioRecord(I)Landroid/support/car/media/CarAudioRecord;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/a/b;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->b:Lcom/google/android/gms/car/CarAudioManager;

    const/4 v1, 0x0

    invoke-interface {p0, v1, v1, p1}, Lcom/google/android/gms/car/CarAudioManager;->createCarAudioRecord(III)Lcom/google/android/gms/car/CarAudioRecord;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/service/a/a/b;-><init>(Lcom/google/android/gms/car/CarAudioRecord;)V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/android/gms/car/CarNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public final getAudioAttributesForCarUsage(I)Landroid/media/AudioAttributes;
    .locals 1

    const/4 p0, 0x1

    packed-switch p1, :pswitch_data_0

    new-instance p0, Ljava/lang/StringBuilder;

    const/16 v0, 0x40

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "An unknown audio usage was passed in.  Audio usage = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CarAudioManagerGms"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    invoke-static {p0, p0}, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a(II)Landroid/media/AudioAttributes;

    move-result-object p0

    return-object p0

    :pswitch_0
    const/4 p0, 0x4

    const/16 p1, 0xd

    invoke-static {p0, p1}, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a(II)Landroid/media/AudioAttributes;

    move-result-object p0

    return-object p0

    :pswitch_1
    const/16 p1, 0xc

    invoke-static {p0, p1}, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a(II)Landroid/media/AudioAttributes;

    move-result-object p0

    return-object p0

    :pswitch_2
    const/4 p1, 0x2

    invoke-static {p1, p0}, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a(II)Landroid/media/AudioAttributes;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final getAudioRecordAudioFormat()Landroid/media/AudioFormat;
    .locals 0

    sget-object p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->c:Landroid/media/AudioFormat;

    return-object p0
.end method

.method public final getAudioRecordMaxBufferSize()I
    .locals 0

    const/high16 p0, 0x80000

    return p0
.end method

.method public final getAudioRecordMinBufferSize()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->b:Lcom/google/android/gms/car/CarAudioManager;

    const/4 v0, 0x0

    invoke-interface {p0, v0, v0}, Lcom/google/android/gms/car/CarAudioManager;->getAudioRecordMinBufferSize(II)I

    move-result p0
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/android/gms/car/CarNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public final isAudioRecordSupported()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->b:Lcom/google/android/gms/car/CarAudioManager;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/google/android/gms/car/CarAudioManager;->isAudioRecordStreamSupported(I)Z

    move-result p0
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public final isMediaMuted()Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public final onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public final requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/google/android/apps/auto/sdk/service/a/a/a;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;II)I

    move-result p0

    return p0
.end method

.method public final requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/media/AudioAttributes;II)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a:Landroid/media/AudioManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "requestAudioFocus"

    const-class v2, Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const-class v3, Landroid/media/AudioAttributes;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/a/a;->a:Landroid/media/AudioManager;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    :goto_0
    const-string p1, "CarAudioManagerGms"

    const-string p2, "Audio focus request failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public final setMediaMute(Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method
