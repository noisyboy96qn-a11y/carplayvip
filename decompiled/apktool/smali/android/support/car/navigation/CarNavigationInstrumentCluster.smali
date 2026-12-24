.class public Landroid/support/car/navigation/CarNavigationInstrumentCluster;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/navigation/CarNavigationInstrumentCluster$ClusterType;
    }
.end annotation


# static fields
.field public static final CLUSTER_TYPE_CUSTOM_IMAGES_SUPPORTED:I = 0x1

.field public static final CLUSTER_TYPE_IMAGE_CODES_ONLY:I = 0x2


# instance fields
.field private final mExtra:Landroid/os/Bundle;

.field private final mImageColorDepthBits:I

.field private final mImageHeight:I

.field private final mImageWidth:I

.field private mMinIntervalMillis:I

.field private final mType:I


# direct methods
.method constructor <init>(IIIII)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;-><init>(IIIIILandroid/os/Bundle;)V

    return-void
.end method

.method constructor <init>(IIIIILandroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mMinIntervalMillis:I

    iput p2, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mType:I

    iput p3, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageWidth:I

    iput p4, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageHeight:I

    iput p5, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageColorDepthBits:I

    new-instance p1, Landroid/os/Bundle;

    if-nez p6, :cond_0

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_0
    invoke-direct {p1, p6}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    :goto_0
    iput-object p1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mExtra:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Landroid/support/car/navigation/CarNavigationInstrumentCluster;)V
    .locals 6

    iget v1, p1, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mMinIntervalMillis:I

    iget v2, p1, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mType:I

    iget v3, p1, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageWidth:I

    iget v4, p1, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageHeight:I

    iget v5, p1, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageColorDepthBits:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;-><init>(IIIII)V

    return-void
.end method

.method public static createCluster(I)Landroid/support/car/navigation/CarNavigationInstrumentCluster;
    .locals 6

    new-instance v0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    move v1, p0

    invoke-direct/range {v0 .. v5}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;-><init>(IIIII)V

    return-object v0
.end method

.method public static createCustomImageCluster(IIII)Landroid/support/car/navigation/CarNavigationInstrumentCluster;
    .locals 6

    new-instance v0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    const/4 v2, 0x1

    move v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;-><init>(IIIII)V

    return-object v0
.end method


# virtual methods
.method public getExtra()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mExtra:Landroid/os/Bundle;

    return-object p0
.end method

.method public getImageColorDepthBits()I
    .locals 0

    iget p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageColorDepthBits:I

    return p0
.end method

.method public getImageHeight()I
    .locals 0

    iget p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageHeight:I

    return p0
.end method

.method public getImageWidth()I
    .locals 0

    iget p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageWidth:I

    return p0
.end method

.method public getMinIntervalMillis()I
    .locals 0

    iget p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mMinIntervalMillis:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mType:I

    return p0
.end method

.method public supportsCustomImages()Z
    .locals 1

    iget p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mType:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CarNavigationInstrumentCluster{ minIntervalMillis: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mMinIntervalMillis:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", imageWidth: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", imageHeight: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", imageColourDepthBits: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mImageColorDepthBits:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extra: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;->mExtra:Landroid/os/Bundle;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
