.class final Lcom/google/android/gms/car/f;
.super Landroidx/fragment/app/FragmentHostCallback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/fragment/app/FragmentHostCallback<",
        "Lcom/google/android/gms/car/e;",
        ">;"
    }
.end annotation


# instance fields
.field private synthetic a:Lcom/google/android/gms/car/e;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/car/e;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    iget-object p1, p1, Lcom/google/android/gms/car/e;->a:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, v0}, Landroidx/fragment/app/FragmentHostCallback;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    return-void
.end method


# virtual methods
.method public final onDump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/gms/car/e;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final onFindViewById(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/car/e;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final synthetic onGetHost()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    return-object p0
.end method

.method public final onGetLayoutInflater()Landroid/view/LayoutInflater;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {v0}, Lcom/google/android/gms/car/e;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0}, Lcom/google/android/gms/car/c;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    return-object p0
.end method

.method public final onGetWindowAnimations()I
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0}, Lcom/google/android/gms/car/e;->c()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    iget p0, p0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    return p0
.end method

.method public final onHasView()Z
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0}, Lcom/google/android/gms/car/e;->c()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onHasWindowAnimations()Z
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0}, Lcom/google/android/gms/car/e;->c()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onShouldSaveFragmentState(Landroidx/fragment/app/Fragment;)Z
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/f;->a:Lcom/google/android/gms/car/e;

    invoke-virtual {p0}, Lcom/google/android/gms/car/e;->b()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onStartActivityFromFragment(Landroidx/fragment/app/Fragment;Landroid/content/Intent;I)V
    .locals 0

    const/4 p0, -0x1

    if-ne p3, p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Starting activity with a requestCode requires a FragmentActivity host"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final onSupportInvalidateOptionsMenu()V
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
