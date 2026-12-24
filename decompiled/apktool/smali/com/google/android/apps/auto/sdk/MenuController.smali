.class public Lcom/google/android/apps/auto/sdk/MenuController;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/MenuController$a;,
        Lcom/google/android/apps/auto/sdk/MenuController$b;,
        Lcom/google/android/apps/auto/sdk/MenuController$c;,
        Lcom/google/android/apps/auto/sdk/MenuController$d;
    }
.end annotation


# instance fields
.field a:Lcom/google/android/apps/auto/sdk/MenuController$d;

.field b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

.field c:Landroid/os/Bundle;

.field d:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Landroid/content/Context;

.field private final f:Lcom/google/android/apps/auto/sdk/m;

.field private final g:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

.field private h:Lcom/google/android/apps/auto/sdk/MenuAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/apps/auto/sdk/m;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/apps/auto/sdk/MenuController;-><init>(Landroid/content/Context;Lcom/google/android/apps/auto/sdk/m;Z)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/google/android/apps/auto/sdk/m;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/google/android/apps/auto/sdk/MenuController;->c:Landroid/os/Bundle;

    new-instance p3, Ljava/util/Stack;

    invoke-direct {p3}, Ljava/util/Stack;-><init>()V

    iput-object p3, p0, Lcom/google/android/apps/auto/sdk/MenuController;->d:Ljava/util/Stack;

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/MenuController;->f:Lcom/google/android/apps/auto/sdk/m;

    new-instance p1, Lcom/google/android/apps/auto/sdk/MenuController$b;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/google/android/apps/auto/sdk/MenuController$b;-><init>(B)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    new-instance p1, Lcom/google/android/apps/auto/sdk/MenuController$c;

    invoke-direct {p1, p0, p2}, Lcom/google/android/apps/auto/sdk/MenuController$c;-><init>(Lcom/google/android/apps/auto/sdk/MenuController;B)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->g:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->f:Lcom/google/android/apps/auto/sdk/m;

    return-object p0
.end method

.method private final b()J
    .locals 3

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->c:Landroid/os/Bundle;

    const-wide/16 v0, 0x3e8

    if-eqz p0, :cond_0

    const-string v2, "max_submenu_levels"

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    :cond_0
    return-wide v0
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/MenuController;)J
    .locals 2

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/MenuController;->b()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/MenuController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->e:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic d(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->g:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 2

    const-string v0, "CSL.MenuController"

    const-string v1, "onDrawerOpening"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->d:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->clear()V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->h:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    invoke-static {v0, p0}, Lcom/google/android/apps/auto/sdk/MenuController$d;->a(Lcom/google/android/apps/auto/sdk/MenuController$d;Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    :cond_0
    return-void
.end method

.method final a(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "onRestoreInstanceState"

    const-string v1, "CSL.MenuController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    if-nez v0, :cond_0

    const-string p0, "Root MenuAdapter is null after day/night mode Activity recreate."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "com.google.android.apps.auto.sdk.MenuController.KEY_SUBMENU_PATH"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    aget v2, p1, v0

    invoke-static {v1, v2}, Lcom/google/android/apps/auto/sdk/MenuController$d;->a(Lcom/google/android/apps/auto/sdk/MenuController$d;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->g:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController$d;->a:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    invoke-interface {p1, p0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->notifyDataSetChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    return-void
.end method

.method public hideMenuButton()V
    .locals 2

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->f:Lcom/google/android/apps/auto/sdk/m;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->c()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "CSL.MenuController"

    const-string v1, "Error hide menu button"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public setRootMenuAdapter(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V
    .locals 3

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x13

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "setRootMenuAdapter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CSL.MenuController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    :goto_0
    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->h:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->c:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a(Landroid/os/Bundle;)V

    :cond_1
    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    if-nez p1, :cond_2

    new-instance p1, Lcom/google/android/apps/auto/sdk/MenuController$d;

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    invoke-direct {p1, p0, v0}, Lcom/google/android/apps/auto/sdk/MenuController$d;-><init>(Lcom/google/android/apps/auto/sdk/MenuController;Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->f:Lcom/google/android/apps/auto/sdk/m;

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/m;->a(Lcom/google/android/apps/auto/sdk/k;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "Error setting menu callbacks"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    return-void
.end method

.method public showMenuButton()V
    .locals 2

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->f:Lcom/google/android/apps/auto/sdk/m;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/m;->b()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "CSL.MenuController"

    const-string v1, "Error showing menu button"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
