.class public final Lcom/otonoj1301/ytcar/media/PlayerSnapshot;
.super Lcom/android/tools/r8/RecordTag;
.source "PlayerSnapshot.java"


# instance fields
.field private final available:Z

.field private final duration:J

.field private final ended:Z

.field private final playing:Z

.field private final position:J

.field private final seekable:Z

.field private final speed:F

.field private final title:Ljava/lang/String;


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 4

    instance-of v0, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable:Z

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position:J

    iget-wide v2, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration:J

    iget-wide v2, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed:F

    iget v1, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title:Ljava/lang/String;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title:Ljava/lang/String;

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
    .locals 9

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-wide v4, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-wide v5, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget-object v7, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(ZZZJJFLjava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "available",
            "playing",
            "ended",
            "position",
            "duration",
            "speed",
            "title",
            "seekable"
        }
    .end annotation

    .line 6
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available:Z

    iput-boolean p2, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing:Z

    iput-boolean p3, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended:Z

    iput-wide p4, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position:J

    iput-wide p6, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration:J

    iput p8, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed:F

    iput-object p9, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title:Ljava/lang/String;

    iput-boolean p10, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable:Z

    return-void
.end method

.method private static boundedMillis(D)J
    .locals 2

    .line 22
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v0, 0x4122750000000000L    # 604800.0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr p0, v0

    double-to-long p0, p0

    return-wide p0

    :cond_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/otonoj1301/ytcar/media/PlayerSnapshot;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 10
    const-string v1, "duration"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->boundedMillis(D)J

    move-result-wide v12

    .line 11
    const-string v1, "position"

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->boundedMillis(D)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v1, v12, v6

    if-lez v1, :cond_0

    .line 12
    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    :cond_0
    move-wide v10, v4

    .line 13
    const-string v4, "speed"

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    .line 14
    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v4

    if-eqz v4, :cond_2

    cmpg-double v2, v7, v2

    if-lez v2, :cond_2

    const-wide/high16 v2, 0x4030000000000000L    # 16.0

    cmpl-double v2, v7, v2

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    move-wide v5, v7

    .line 15
    :cond_2
    :goto_0
    const-string v2, "title"

    const-string v3, "YouTube"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 16
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    const/16 v7, 0x12c

    if-le v3, v7, :cond_3

    invoke-virtual {v2, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :cond_3
    move-object v15, v2

    .line 17
    new-instance v2, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    const-string v3, "available"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    const-string v3, "playing"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    const-string v3, "ended"

    .line 18
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    double-to-float v14, v5

    const-string v3, "seekable"

    .line 19
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-lez v1, :cond_4

    const/4 v4, 0x1

    :cond_4
    move-object v6, v2

    move/from16 v16, v4

    invoke-direct/range {v6 .. v16}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;-><init>(ZZZJJFLjava/lang/String;Z)V

    return-object v6
.end method

.method public static idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;
    .locals 11

    .line 8
    new-instance v0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    const-string v9, "YouTube"

    const/4 v10, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v10}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;-><init>(ZZZJJFLjava/lang/String;Z)V

    return-object v0
.end method


# virtual methods
.method public available()Z
    .locals 0

    .line 6
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available:Z

    return p0
.end method

.method public duration()J
    .locals 2

    .line 6
    iget-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration:J

    return-wide v0
.end method

.method public ended()Z
    .locals 0

    .line 6
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended:Z

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 6
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 10

    .line 6
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available:Z

    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing:Z

    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended:Z

    iget-boolean v3, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable:Z

    iget-wide v4, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position:J

    iget-wide v6, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration:J

    iget v8, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed:F

    iget-object v9, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title:Ljava/lang/String;

    invoke-static/range {v0 .. v9}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(ZZZZJJFLjava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public playing()Z
    .locals 0

    .line 6
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing:Z

    return p0
.end method

.method public position()J
    .locals 2

    .line 6
    iget-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position:J

    return-wide v0
.end method

.method public seekable()Z
    .locals 0

    .line 6
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable:Z

    return p0
.end method

.method public speed()F
    .locals 0

    .line 6
    iget p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed:F

    return p0
.end method

.method public title()Ljava/lang/String;
    .locals 0

    .line 6
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 6
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    const-string v1, "available;playing;ended;position;duration;speed;title;seekable"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
