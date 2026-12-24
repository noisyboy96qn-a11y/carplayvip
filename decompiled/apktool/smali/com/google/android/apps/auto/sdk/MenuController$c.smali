.class final Lcom/google/android/apps/auto/sdk/MenuController$c;
.super Lcom/google/android/apps/auto/sdk/MenuController$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/MenuController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "c"
.end annotation


# instance fields
.field private final b:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Lcom/google/android/apps/auto/sdk/MenuController;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/apps/auto/sdk/MenuController$a;-><init>(Lcom/google/android/apps/auto/sdk/MenuController;B)V

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/MenuController$c;->b:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/apps/auto/sdk/MenuController;B)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/apps/auto/sdk/MenuController$c;-><init>(Lcom/google/android/apps/auto/sdk/MenuController;)V

    return-void
.end method


# virtual methods
.method public final hideLoadingIndicator()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController$c;->b:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/apps/auto/sdk/ab;

    invoke-direct {v1, p0}, Lcom/google/android/apps/auto/sdk/ab;-><init>(Lcom/google/android/apps/auto/sdk/MenuController$c;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final notifyDataSetChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController$c;->b:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/apps/auto/sdk/y;

    invoke-direct {v1, p0, p1}, Lcom/google/android/apps/auto/sdk/y;-><init>(Lcom/google/android/apps/auto/sdk/MenuController$c;Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final notifyItemChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;I)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController$c;->b:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/apps/auto/sdk/z;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/android/apps/auto/sdk/z;-><init>(Lcom/google/android/apps/auto/sdk/MenuController$c;Lcom/google/android/apps/auto/sdk/MenuAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final showLoadingIndicator()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController$c;->b:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/apps/auto/sdk/aa;

    invoke-direct {v1, p0}, Lcom/google/android/apps/auto/sdk/aa;-><init>(Lcom/google/android/apps/auto/sdk/MenuController$c;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
