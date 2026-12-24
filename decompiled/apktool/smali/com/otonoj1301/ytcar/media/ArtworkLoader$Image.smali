.class public final Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;
.super Lcom/android/tools/r8/RecordTag;
.source "ArtworkLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/media/ArtworkLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Image"
.end annotation


# instance fields
.field private final icon:Landroid/graphics/Bitmap;

.field private final uri:Landroid/net/Uri;


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri:Landroid/net/Uri;

    iget-object v1, p1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon:Landroid/graphics/Bitmap;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon:Landroid/graphics/Bitmap;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic $record$getFieldsAsObjects()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri:Landroid/net/Uri;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon:Landroid/graphics/Bitmap;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "uri",
            "icon"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri:Landroid/net/Uri;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon:Landroid/graphics/Bitmap;

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public icon()Landroid/graphics/Bitmap;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 28
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    const-string v1, "uri;icon"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public uri()Landroid/net/Uri;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri:Landroid/net/Uri;

    return-object p0
.end method
