.class public final Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ButtonDef"
.end annotation


# instance fields
.field public final defDouble:Ljava/lang/String;

.field public final defLong:Ljava/lang/String;

.field public final defSingle:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    .line 61
    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->title:Ljava/lang/String;

    .line 62
    iput-object p3, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defSingle:Ljava/lang/String;

    .line 63
    iput-object p4, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defDouble:Ljava/lang/String;

    .line 64
    iput-object p5, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defLong:Ljava/lang/String;

    .line 65
    return-void
.end method


# virtual methods
.method public defaultFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 68
    const-string v0, "double"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defDouble:Ljava/lang/String;

    return-object p1

    .line 69
    :cond_0
    const-string v0, "long"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defLong:Ljava/lang/String;

    return-object p1

    .line 70
    :cond_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defSingle:Ljava/lang/String;

    return-object p1
.end method
