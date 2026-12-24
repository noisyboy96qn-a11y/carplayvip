.class public Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;
.super Lcom/google/android/apps/auto/sdk/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$Builder;,
        Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$DistanceUnit;,
        Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$TurnEventType;,
        Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$TurnSide;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:I

.field private b:Ljava/lang/CharSequence;

.field private c:I

.field private d:I

.field private e:I

.field private f:[B

.field private g:I

.field private h:I

.field private i:I

.field private j:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/b;

    const-class v1, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/b;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->i:I

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b:Ljava/lang/CharSequence;

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;[B)[B
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->f:[B

    return-object p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->d:I

    return p1
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->e:I

    return p1
.end method

.method static synthetic d(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->c:I

    return p1
.end method

.method static synthetic e(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g:I

    return p1
.end method

.method static synthetic f(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h:I

    return p1
.end method

.method static synthetic g(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->j:I

    return p1
.end method

.method static synthetic h(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->i:I

    return p1
.end method


# virtual methods
.method public getSecondsUntilTurnEvent()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h:I

    return p0
.end method

.method public getTurnAngle()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->d:I

    return p0
.end method

.method public getTurnDisplayDistanceE3()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->i:I

    return p0
.end method

.method public getTurnDistanceMeters()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g:I

    return p0
.end method

.method public getTurnDistanceUnit()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->j:I

    return p0
.end method

.method public getTurnEventRoadName()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getTurnEventType()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a:I

    return p0
.end method

.method public getTurnImage()[B
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->f:[B

    return-object p0
.end method

.method public getTurnNumber()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->e:I

    return p0
.end method

.method public getTurnSide()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->c:I

    return p0
.end method

.method public hasSecondsUntilTurnEvent()Z
    .locals 1

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasTurnAngle()Z
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->d:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasTurnDisplayDistanceE3()Z
    .locals 1

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->i:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasTurnDistanceMeters()Z
    .locals 1

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasTurnNumber()Z
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->e:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected readFromBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "turn_event"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a:I

    const-string v0, "turn_event_road"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b:Ljava/lang/CharSequence;

    const-string v0, "turn_event_side"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->c:I

    const-string v0, "turn_angle"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->d:I

    const-string v0, "turn_number"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->e:I

    const-string v0, "turn_image"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->f:[B

    const-string v0, "turn_distance"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g:I

    const-string v0, "sec_to_turn"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h:I

    const-string v0, "turn_unit"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->j:I

    const-string v0, "turn_distance_e3"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->i:I

    return-void
.end method

.method protected writeToBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "turn_event"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->a:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "turn_event_road"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->b:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v0, "turn_event_side"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->c:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "turn_angle"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->d:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "turn_number"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->e:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "turn_image"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->f:[B

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    const-string v0, "turn_distance"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->g:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "sec_to_turn"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->h:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "turn_unit"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->j:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "turn_distance_e3"

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->i:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
