.class final Lcom/google/android/apps/auto/sdk/vanagon/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field final synthetic a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

.field private synthetic b:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/vanagon/a;->a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/vanagon/a;->b:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getScreenshot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v0, p1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x0

    aget-object p1, p1, v0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/a;->a:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)Ljava/lang/Class;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/vanagon/a;->b:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;

    new-instance p2, Lcom/google/android/apps/auto/sdk/vanagon/b;

    invoke-direct {p2, p0, p3}, Lcom/google/android/apps/auto/sdk/vanagon/b;-><init>(Lcom/google/android/apps/auto/sdk/vanagon/a;[Ljava/lang/Object;)V

    invoke-interface {p1, p2}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;->getScreenshot(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider$OnCompleteListener;)V

    return-object v1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const-string p2, "Could not invoke this method in screenshotProvider: "

    if-eqz p1, :cond_1

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_0
    const-string p1, "GH.PhoneSysUiClient"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method
