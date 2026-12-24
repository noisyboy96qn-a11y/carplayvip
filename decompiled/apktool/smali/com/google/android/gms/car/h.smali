.class final Lcom/google/android/gms/car/h;
.super Landroid/os/Handler;


# instance fields
.field private synthetic a:Lcom/google/android/gms/car/e;


# direct methods
.method constructor <init>(Lcom/google/android/gms/car/e;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/car/h;->a:Lcom/google/android/gms/car/e;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/car/h;->a:Lcom/google/android/gms/car/e;

    iget-object p1, p1, Lcom/google/android/gms/car/e;->b:Landroidx/fragment/app/FragmentController;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentController;->dispatchResume()V

    iget-object p0, p0, Lcom/google/android/gms/car/h;->a:Lcom/google/android/gms/car/e;

    iget-object p0, p0, Lcom/google/android/gms/car/e;->b:Landroidx/fragment/app/FragmentController;

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentController;->execPendingActions()Z

    return-void

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/car/h;->a:Lcom/google/android/gms/car/e;

    iget-boolean p1, p1, Lcom/google/android/gms/car/e;->c:Z

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/google/android/gms/car/h;->a:Lcom/google/android/gms/car/e;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/google/android/gms/car/e;->a(Z)V

    :cond_2
    return-void
.end method
