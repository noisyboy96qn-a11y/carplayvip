.class public abstract Lcom/google/android/apps/auto/sdk/MenuAdapter;
.super Ljava/lang/Object;


# instance fields
.field a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

.field private final b:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/google/android/apps/auto/sdk/MenuAdapter;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/google/android/apps/auto/sdk/MenuAdapter;

.field private d:Z

.field protected mConfig:Landroid/os/Bundle;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->b:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/apps/auto/sdk/MenuAdapter;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->c:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    return-object p0
.end method

.method public final a(I)Lcom/google/android/apps/auto/sdk/MenuAdapter;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->b:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;

    return-object p0
.end method

.method public final a(ILcom/google/android/apps/auto/sdk/MenuAdapter;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->b:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method final a(Landroid/os/Bundle;)V
    .locals 4

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->mConfig:Landroid/os/Bundle;

    const/4 v0, 0x3

    const-string v1, "CSL.MenuAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x26

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "recieved new config bundle "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " in object "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final a(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->c:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    return-void
.end method

.method public abstract getMenuItem(I)Lcom/google/android/apps/auto/sdk/MenuItem;
.end method

.method public abstract getMenuItemCount()I
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public hideLoadingIndicator()V
    .locals 1

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->d:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->d:Z

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->hideLoadingIndicator()V

    :cond_1
    :goto_0
    return-void
.end method

.method public notifyDataSetChanged()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    if-nez v0, :cond_0

    const-string p0, "CSL.MenuAdapter"

    const-string v0, "Cannot notify dataset changed because this MenuAdapter is not connected to a root menu"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->b:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    invoke-interface {v0, p0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->notifyDataSetChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    return-void
.end method

.method public notifyItemChanged(I)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    if-nez v0, :cond_0

    const-string p0, "CSL.MenuAdapter"

    const-string p1, "Cannot notify item changed because this MenuAdapter is not connected to a root menu"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->b:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    invoke-interface {v0, p0, p1}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->notifyItemChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;I)V

    return-void
.end method

.method public onAttach(Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    iget-boolean p1, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->d:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->showLoadingIndicator()V

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->onEnter()V

    return-void
.end method

.method public onDetach()V
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->onExit()V

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->d:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapter;->hideLoadingIndicator()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    return-void
.end method

.method public onEnter()V
    .locals 0

    return-void
.end method

.method public onExit()V
    .locals 0

    return-void
.end method

.method public onLoadSubmenu(I)Lcom/google/android/apps/auto/sdk/MenuAdapter;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onMenuItemClicked(I)V
    .locals 0

    return-void
.end method

.method public showLoadingIndicator()V
    .locals 1

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->d:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->d:Z

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/MenuAdapter;->a:Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;->showLoadingIndicator()V

    :cond_1
    :goto_0
    return-void
.end method
