.class abstract Lcom/google/android/apps/auto/sdk/nav/e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract a()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method final a(Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/e;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    return-void
.end method

.method protected final b()Z
    .locals 1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/e;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    if-nez p0, :cond_1

    const/4 p0, 0x5

    const-string v0, "GH.NavManager"

    invoke-static {v0, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Navigation client is not yet registered. Call registerClient() first"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
