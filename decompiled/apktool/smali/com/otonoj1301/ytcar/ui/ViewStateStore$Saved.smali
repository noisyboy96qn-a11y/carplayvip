.class public final Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;
.super Lcom/android/tools/r8/RecordTag;
.source "ViewStateStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/ViewStateStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Saved"
.end annotation


# instance fields
.field private final fullView:Z

.field private final playing:Z

.field private final position:J

.field private final url:Ljava/lang/String;


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 4

    instance-of v0, p1, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing:Z

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position:J

    iget-wide v2, p1, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url:Ljava/lang/String;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url:Ljava/lang/String;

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
    .locals 3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url:Ljava/lang/String;

    iget-wide v1, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;JZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "url",
            "position",
            "fullView",
            "playing"
        }
    .end annotation

    .line 8
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url:Ljava/lang/String;

    iput-wide p2, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position:J

    iput-boolean p4, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView:Z

    iput-boolean p5, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 8
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public fullView()Z
    .locals 0

    .line 8
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView:Z

    return p0
.end method

.method public final hashCode()I
    .locals 4

    .line 8
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView:Z

    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing:Z

    iget-wide v2, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position:J

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(ZZJLjava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public playing()Z
    .locals 0

    .line 8
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing:Z

    return p0
.end method

.method public position()J
    .locals 2

    .line 8
    iget-wide v0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position:J

    return-wide v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 8
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;

    const-string v1, "url;position;fullView;playing"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public url()Ljava/lang/String;
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url:Ljava/lang/String;

    return-object p0
.end method
