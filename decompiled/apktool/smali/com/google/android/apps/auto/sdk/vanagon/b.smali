.class final Lcom/google/android/apps/auto/sdk/vanagon/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider$OnCompleteListener;


# instance fields
.field private synthetic a:[Ljava/lang/Object;

.field private synthetic b:Lcom/google/android/apps/auto/sdk/vanagon/a;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/vanagon/a;[Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/vanagon/b;->b:Lcom/google/android/apps/auto/sdk/vanagon/a;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/vanagon/b;->a:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onScreenshotComplete(Landroid/graphics/Bitmap;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/b;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "onScreenshotComplete"

    const-class v3, Landroid/graphics/Bitmap;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/b;->a:[Ljava/lang/Object;

    aget-object v1, v2, v1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    :goto_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/b;->b:Lcom/google/android/apps/auto/sdk/vanagon/a;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/a;->a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

    invoke-static {p0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;Ljava/lang/Exception;)Ljava/lang/RuntimeException;

    return-void

    :catch_3
    const-string p0, "GH.PhoneSysUiClient"

    const-string p1, "Method is not loaded."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
