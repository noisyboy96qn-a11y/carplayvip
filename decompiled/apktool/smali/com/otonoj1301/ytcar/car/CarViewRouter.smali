.class public final Lcom/otonoj1301/ytcar/car/CarViewRouter;
.super Ljava/lang/Object;
.source "CarViewRouter.java"


# static fields
.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/otonoj1301/ytcar/car/YTCarActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/otonoj1301/ytcar/car/CarViewRouter;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static register(Lcom/otonoj1301/ytcar/car/YTCarActivity;)V
    .locals 1

    .line 15
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/otonoj1301/ytcar/car/CarViewRouter;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static showCurrent()Z
    .locals 6

    .line 24
    const-string v0, "YTCarRoute"

    sget-object v1, Lcom/otonoj1301/ytcar/car/CarViewRouter;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/otonoj1301/ytcar/car/YTCarActivity;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 27
    :cond_0
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/content/ComponentName;

    const-class v5, Lcom/otonoj1301/ytcar/car/YTCarService;

    invoke-direct {v4, v1, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 28
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "com.google.android.gms.car.category.CATEGORY_PROJECTION"

    .line 29
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0x20020000

    .line 30
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    .line 31
    invoke-virtual {v1, v3}, Lcom/otonoj1301/ytcar/car/YTCarActivity;->startCarActivity(Landroid/content/Intent;)V

    .line 32
    const-string v1, "Requested existing projection view"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v1

    .line 35
    const-string v3, "Could not open projection view"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method public static unregister(Lcom/otonoj1301/ytcar/car/YTCarActivity;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 19
    sget-object v0, Lcom/otonoj1301/ytcar/car/CarViewRouter;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    sget-object p0, Lcom/otonoj1301/ytcar/car/CarViewRouter;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_1
    :goto_0
    return-void
.end method
