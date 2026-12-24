.class public Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;
.super Lcom/google/android/apps/auto/sdk/a;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/b;

    const-class v1, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/b;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    return-void
.end method


# virtual methods
.method public getImageDepthBits()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->d:I

    return p0
.end method

.method public getImageHeight()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->c:I

    return p0
.end method

.method public getImageWidth()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->b:I

    return p0
.end method

.method public getMinMessageIntervalMs()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->a:I

    return p0
.end method

.method protected readFromBundle(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "min_interval"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->a:I

    const-string v0, "img_width"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->b:I

    const-string v0, "img_height"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->c:I

    const-string v0, "img_depth"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->d:I

    const-string v0, "supports_images"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->e:Z

    return-void
.end method

.method public supportsImages()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->e:Z

    return p0
.end method

.method protected writeToBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "min_interval"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->a:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "img_width"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->b:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "img_height"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->c:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "img_depth"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->d:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "supports_images"

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->e:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
