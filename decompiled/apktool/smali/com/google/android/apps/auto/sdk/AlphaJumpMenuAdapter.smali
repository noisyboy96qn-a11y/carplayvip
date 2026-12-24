.class public abstract Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;
.super Lcom/google/android/apps/auto/sdk/MenuAdapter;


# static fields
.field protected static final SUPPORTED_CHARACTER_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field

.field protected static final SUPPORTED_CHARACTER_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:Z

.field private c:Z

.field protected final mAlphaJumpKeyItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 28

    const/16 v0, 0x30

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v0, 0x41

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    const/16 v0, 0x42

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    const/16 v0, 0x43

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    const/16 v0, 0x44

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    const/16 v0, 0x45

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    const/16 v0, 0x46

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v7

    const/16 v0, 0x47

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v8

    const/16 v0, 0x48

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v9

    const/16 v0, 0x49

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v10

    const/16 v0, 0x4a

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    const/16 v0, 0x4b

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    const/16 v0, 0x4c

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v13

    const/16 v0, 0x4d

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v14

    const/16 v0, 0x4e

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v15

    const/16 v0, 0x4f

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v16

    const/16 v0, 0x50

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v17

    const/16 v0, 0x51

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v18

    const/16 v0, 0x52

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v19

    const/16 v0, 0x53

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v20

    const/16 v0, 0x54

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v21

    const/16 v0, 0x55

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v22

    const/16 v0, 0x56

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v23

    const/16 v0, 0x57

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v24

    const/16 v0, 0x58

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v25

    const/16 v0, 0x59

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v26

    const/16 v0, 0x5a

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v27

    filled-new-array/range {v1 .. v27}, [Ljava/lang/Character;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->SUPPORTED_CHARACTER_LIST:Ljava/util/List;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->SUPPORTED_CHARACTER_SET:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->mAlphaJumpKeyItemList:Ljava/util/List;

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-void
.end method

.method private final b()V
    .locals 9

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->getMenuItemCount()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    iget-object v4, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->mConfig:Landroid/os/Bundle;

    const/4 v5, 0x3

    const-string v6, "CSL.AlphaJumpMenuAdapte"

    if-eqz v4, :cond_3

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->mConfig:Landroid/os/Bundle;

    const-string v4, "touch_enabled"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->getMenuItemCount()I

    move-result v4

    iget-object v7, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->mConfig:Landroid/os/Bundle;

    const-string v8, "minimum_menu_items_for_alpha_jump"

    invoke-virtual {v7, v8, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lt v4, v1, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    iget-object v4, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->mConfig:Landroid/os/Bundle;

    const-string v7, "alpha_jump_language_supported"

    invoke-virtual {v4, v7, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    goto :goto_2

    :cond_3
    invoke-static {v6, v5}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "config was null"

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    move v1, v0

    move v0, v3

    move v4, v0

    :goto_2
    iget-boolean v7, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->c:Z

    if-nez v7, :cond_5

    if-eqz v0, :cond_5

    if-eqz v1, :cond_5

    if-eqz v4, :cond_5

    move v3, v2

    :cond_5
    invoke-static {v6, v5}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v0, v1, v4, v5}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "touchEnabled %s, isLongList %s, isLanguageSupported %s, showAlphaJump %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    if-eqz v3, :cond_7

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->b:Z

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->enableAlphaJump()V

    :cond_7
    :goto_3
    return-void
.end method


# virtual methods
.method public hideLoadingIndicator()V
    .locals 1

    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->hideLoadingIndicator()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->c:Z

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->b()V

    return-void
.end method

.method public notifyDataSetChanged()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    if-nez v0, :cond_0

    const-string p0, "CSL.AlphaJumpMenuAdapte"

    const-string v0, "Cannot notify dataset changed because this AlphaJumpMenuAdapter is not connected to a root menu"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    invoke-interface {v0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->disableAlphaJump()V

    :cond_1
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->notifyDataSetChanged()V

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->b()V

    return-void
.end method

.method public onAttach(Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->onAttach(Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;)V

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->b()V

    return-void
.end method

.method public onDetach()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->b:Z

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->c:Z

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    invoke-interface {v0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->disableAlphaJump()V

    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->onDetach()V

    return-void
.end method

.method public showLoadingIndicator()V
    .locals 1

    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->showLoadingIndicator()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/AlphaJumpMenuAdapter;->c:Z

    return-void
.end method
