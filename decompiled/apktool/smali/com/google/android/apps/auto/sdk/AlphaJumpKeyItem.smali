.class public Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;
.super Lcom/google/android/apps/auto/sdk/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:C

.field private b:Z

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/b;

    const-class v1, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/b;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)C
    .locals 0

    iget-char p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a:C

    return p0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;C)C
    .locals 0

    iput-char p1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a:C

    return p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b:Z

    return p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b:Z

    return p0
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    return p0
.end method


# virtual methods
.method public getCharacter()C
    .locals 0

    iget-char p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a:C

    return p0
.end method

.method public getJumpPosition()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    return p0
.end method

.method public isEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b:Z

    return p0
.end method

.method protected readFromBundle(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "character"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getChar(Ljava/lang/String;)C

    move-result v0

    iput-char v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a:C

    const-string v0, "is_enabled"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b:Z

    const-string v0, "jump_position"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[AlphaJumpKeyItem , character "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char v1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", isEnabled "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", jumpPosition "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeToBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "character"

    iget-char v1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a:C

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putChar(Ljava/lang/String;C)V

    const-string v0, "is_enabled"

    iget-boolean v1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "jump_position"

    iget p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
