.class public final Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ActionDef"
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final label:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;->id:Ljava/lang/String;

    .line 48
    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;->label:Ljava/lang/String;

    .line 49
    return-void
.end method
