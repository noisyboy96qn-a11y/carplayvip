.class public final Lcom/otonoj1301/ytcar/core/VoiceCommand;
.super Lcom/android/tools/r8/RecordTag;
.source "VoiceCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;
    }
.end annotation


# instance fields
.field private final milliseconds:J

.field private final text:Ljava/lang/String;

.field private final type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 4

    instance-of v0, p1, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds:J

    iget-wide v2, p1, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    iget-object v1, p1, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text:Ljava/lang/String;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text:Ljava/lang/String;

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
    .locals 4

    iget-object v0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text:Ljava/lang/String;

    iget-wide v2, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "type",
            "text",
            "milliseconds"
        }
    .end annotation

    .line 3
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text:Ljava/lang/String;

    iput-wide p3, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds:J

    return-void
.end method

.method public static of(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;)Lcom/otonoj1301/ytcar/core/VoiceCommand;
    .locals 4

    .line 5
    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    const-string v1, ""

    const-wide/16 v2, 0x0

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 3
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 3

    .line 3
    iget-wide v0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds:J

    iget-object v2, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(JLjava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public milliseconds()J
    .locals 2

    .line 3
    iget-wide v0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds:J

    return-wide v0
.end method

.method public text()Ljava/lang/String;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text:Ljava/lang/String;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 3
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    const-string v1, "type;text;milliseconds"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public type()Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    return-object p0
.end method
