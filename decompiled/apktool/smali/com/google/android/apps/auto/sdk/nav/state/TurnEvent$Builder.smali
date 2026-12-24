.class public Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    return-void
.end method


# virtual methods
.method public build()Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    return-object p0
.end method

.method public setRoundaboutTurnEvent(II)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/16 v0, 0x168

    if-gt p1, v0, :cond_1

    if-lez p1, :cond_1

    if-lez p2, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    const/16 v1, 0xd

    invoke-static {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {p1, p2}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->c(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Turn number must be > 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Turn angle must be in [1, 360]"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setSecondsUntilTurnEvent(I)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->f(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "turnEtaSeconds must be >= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTurnDisplayDistanceE3(I)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "displayDistanceE3 must be >= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTurnDistanceMeters(I)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->e(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "distanceMeters must be >= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTurnDistanceUnit(I)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0
.end method

.method public setTurnEventRoadName(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Road name must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTurnEventType(I)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-lez p1, :cond_0

    const/16 v0, 0x13

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {p1, v0}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->c(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x21

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "turnEvent is invalid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTurnImage([B)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;[B)[B

    return-object p0
.end method

.method public setTurnSide(I)Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->d(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "turnSide must be one of TurnSide.LEFT, TurnSide.RIGHT or TurnSide.UNKNOWN"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
