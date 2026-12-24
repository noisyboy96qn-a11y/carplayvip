.class public final Lcom/otonoj1301/ytcar/core/PositionRestore;
.super Ljava/lang/Object;
.source "PositionRestore.java"


# instance fields
.field private lastAttempt:J

.field private position:J

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 7
    iput-wide v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->lastAttempt:J

    return-void
.end method


# virtual methods
.method public arm(Ljava/lang/String;J)V
    .locals 2

    .line 10
    iput-object p1, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->url:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 11
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->position:J

    const-wide/16 p1, -0x1

    .line 12
    iput-wide p1, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->lastAttempt:J

    return-void
.end method

.method public cancel()V
    .locals 2

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->url:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->position:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->lastAttempt:J

    return-void
.end method

.method public next(Ljava/lang/String;JJZZJ)J
    .locals 3

    .line 21
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/core/PositionRestore;->pending()Z

    move-result v0

    const-wide/16 v1, -0x1

    if-nez v0, :cond_0

    return-wide v1

    .line 22
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->url:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/core/PositionRestore;->cancel()V

    return-wide v1

    :cond_1
    if-nez p7, :cond_5

    if-eqz p6, :cond_5

    .line 23
    iget-wide p6, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->position:J

    cmp-long p1, p4, p6

    if-gez p1, :cond_2

    goto :goto_0

    :cond_2
    sub-long/2addr p2, p6

    .line 24
    invoke-static {p2, p3}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    const-wide/16 p3, 0x5dc

    cmp-long p1, p1, p3

    if-gtz p1, :cond_3

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/core/PositionRestore;->cancel()V

    return-wide v1

    .line 25
    :cond_3
    iget-wide p1, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->lastAttempt:J

    const-wide/16 p5, 0x0

    cmp-long p5, p1, p5

    if-ltz p5, :cond_4

    sub-long p1, p8, p1

    cmp-long p1, p1, p3

    if-gez p1, :cond_4

    return-wide v1

    .line 26
    :cond_4
    iput-wide p8, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->lastAttempt:J

    .line 27
    iget-wide p0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->position:J

    return-wide p0

    :cond_5
    :goto_0
    return-wide v1
.end method

.method public pending()Z
    .locals 4

    .line 16
    iget-object v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->url:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/core/PositionRestore;->position:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
