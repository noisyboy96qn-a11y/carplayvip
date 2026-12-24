.class final synthetic Lcom/google/android/apps/auto/sdk/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/google/android/apps/auto/sdk/MenuController$c;

.field private final b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

.field private final c:I


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/MenuController$c;Lcom/google/android/apps/auto/sdk/MenuAdapter;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/z;->a:Lcom/google/android/apps/auto/sdk/MenuController$c;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/z;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    iput p3, p0, Lcom/google/android/apps/auto/sdk/z;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/z;->a:Lcom/google/android/apps/auto/sdk/MenuController$c;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/z;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    iget p0, p0, Lcom/google/android/apps/auto/sdk/z;->c:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x30

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v4, "notifyItemChanged "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", displayPosition: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CSL.MenuController"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    iget-object v2, v2, Lcom/google/android/apps/auto/sdk/MenuController;->a:Lcom/google/android/apps/auto/sdk/MenuController$d;

    iget-object v2, v2, Lcom/google/android/apps/auto/sdk/MenuController$d;->a:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    if-ne v1, v2, :cond_0

    :try_start_0
    iget-object v0, v0, Lcom/google/android/apps/auto/sdk/MenuController$a;->a:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Lcom/google/android/apps/auto/sdk/MenuController;)Lcom/google/android/apps/auto/sdk/m;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/google/android/apps/auto/sdk/m;->a(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error notifying item changed"

    invoke-static {v3, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method
