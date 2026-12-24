.class public Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    return-void
.end method


# virtual methods
.method public build()Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)C

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->SUPPORTED_CHARACTER_SET:Ljava/util/Set;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->b(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->c(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The character is enabled but there is not a jump position."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The character is not supported."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The character must be non-null."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setCharacter(C)Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;C)C

    return-object p0
.end method

.method public setEnabled(Z)Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;Z)Z

    return-object p0
.end method

.method public setJumpPosition(I)Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem$Builder;->a:Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;->a(Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;I)I

    return-object p0
.end method
