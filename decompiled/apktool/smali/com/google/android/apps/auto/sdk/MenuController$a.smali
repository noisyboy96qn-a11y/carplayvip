.class abstract Lcom/google/android/apps/auto/sdk/MenuController$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/MenuController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/google/android/apps/auto/sdk/MenuController;


# direct methods
.method private constructor <init>(Lcom/google/android/apps/auto/sdk/MenuController;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/apps/auto/sdk/MenuController;B)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/apps/auto/sdk/MenuController$a;-><init>(Lcom/google/android/apps/auto/sdk/MenuController;)V

    return-void
.end method


# virtual methods
.method final a()V
    .locals 2

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->d()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "CSL.MenuController"

    const-string v1, "Error showing loading indication"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method final a(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V
    .locals 3

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x15

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "notifyDataSetChanged "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CSL.MenuController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    iget-object v0, v0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    iget-object v0, v0, Lcom/google/android/apps/auto/sdk/MenuController$d;->a:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->a()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "Error notifying data set changed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public activateAlphaJumpKeyboard(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/m;->a(Ljava/util/List;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "CSL.MenuController"

    const-string v0, "Error activating AlphaJumpKeyboard."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method final b()V
    .locals 2

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->e()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "CSL.MenuController"

    const-string v1, "Error hiding loading indicator"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public disableAlphaJump()V
    .locals 2

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->g()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "CSL.MenuController"

    const-string v1, "Error disabling AlphaJump."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public enableAlphaJump()V
    .locals 2

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object p0

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->f()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "CSL.MenuController"

    const-string v1, "Error enabling AlphaJump."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
