.class public Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;,
        Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;,
        Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider$OnCompleteListener;
    }
.end annotation


# static fields
.field public static final FACET_HOME:I = 0x1

.field public static final FACET_MAPS:I = 0x4

.field public static final FACET_MEDIA:I = 0x2

.field public static final FACET_OTHER:I = 0x5

.field public static final FACET_PHONE:I = 0x3

.field public static final FACET_UNKNOWN:I

.field public static sTestOnlyPackageNameOverride:Ljava/lang/String;

.field public static sTestOnlySystemUIClassName:Ljava/lang/String;

.field public static sTestOnlyUseThreadClassLoader:Z


# instance fields
.field private a:Landroid/app/Activity;

.field private b:Ljava/lang/Object;

.field private c:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private d:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private e:Ljava/lang/reflect/Method;

.field private f:Ljava/lang/reflect/Method;

.field private g:Ljava/lang/reflect/Method;

.field private h:Ljava/lang/reflect/Method;

.field private i:Ljava/lang/reflect/Method;

.field private j:Ljava/lang/reflect/Method;

.field private k:Ljava/lang/reflect/Method;

.field private l:Ljava/lang/reflect/Method;

.field private m:Ljava/lang/reflect/Method;

.field private n:Ljava/lang/reflect/Method;

.field private o:Ljava/lang/reflect/Method;

.field private p:Ljava/lang/reflect/Method;

.field private q:Ljava/lang/reflect/Method;

.field private r:Ljava/lang/reflect/Method;

.field private s:Ljava/lang/reflect/Method;

.field private t:Ljava/lang/reflect/Method;

.field private u:Ljava/lang/reflect/Method;

.field private v:Ljava/lang/reflect/Method;

.field private w:Ljava/lang/reflect/Method;

.field private x:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

.field private final y:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/vanagon/c;

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/vanagon/c;-><init>(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->y:Landroid/content/BroadcastReceiver;

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    return-void
.end method

.method private final a()Landroid/view/ViewGroup;
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->getActivityRootView()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b:Ljava/lang/Object;

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b:Ljava/lang/Object;

    if-nez v1, :cond_0

    const-string p0, "CarModeSysUI could not be created. fallback to regular Android system UI"

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->e:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->o:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Install can only be called once."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)Ljava/lang/Class;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->d:Ljava/lang/Class;

    return-object p0
.end method

.method private final varargs a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p0, "GH.PhoneSysUiClient"

    const-string p1, "Method is not loaded. no op and return null."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b:Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    :goto_0
    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/Exception;)Ljava/lang/RuntimeException;

    :cond_1
    return-object v0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;Ljava/lang/Exception;)Ljava/lang/RuntimeException;
    .locals 0

    invoke-static {p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/Exception;)Ljava/lang/RuntimeException;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/Exception;)Ljava/lang/RuntimeException;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "PhoneSysUiClient failure: "

    if-eqz v1, :cond_0

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_0
    const-string v1, "GH.PhoneSysUiClient"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    instance-of v0, p0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/InvocationTargetException;

    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x20

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Invocation exception caused by: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "Fatal failure interacting with VnClient: "

    if-eqz v0, :cond_2

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->sTestOnlyPackageNameOverride:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Lcom/google/android/gms/car/g;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    const-string v1, "GH.PhoneSysUiClient"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;)Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->x:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

    return-object p0
.end method

.method private final b()Ljava/lang/Object;
    .locals 8

    const-string v0, "showFacetNavigation"

    const-string v1, "GH.PhoneSysUiClient"

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    const/4 v5, 0x3

    invoke-virtual {v4, v3, v5}, Landroid/app/Activity;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v3
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_9

    invoke-virtual {v3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    sget-boolean v5, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->sTestOnlyUseThreadClassLoader:Z

    if-eqz v5, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    :cond_0
    :try_start_1
    sget-object v5, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->sTestOnlySystemUIClassName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_8

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    const-string v5, "com.google.android.gearhead.vanagon.thirdparty.CarModeSysUI"

    :goto_0
    :try_start_2
    invoke-virtual {v4, v5}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_8

    :try_start_3
    const-string v6, "onCreate"

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->e:Ljava/lang/reflect/Method;

    const-string v6, "onDestroy"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->f:Ljava/lang/reflect/Method;

    const-string v6, "onStart"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->g:Ljava/lang/reflect/Method;

    const-string v6, "onStop"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->h:Ljava/lang/reflect/Method;

    const-string v6, "onResume"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->i:Ljava/lang/reflect/Method;

    const-string v6, "onWindowFocusChanged"

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->l:Ljava/lang/reflect/Method;

    const-string v6, "onConfigurationChanged"

    const-class v7, Landroid/content/res/Configuration;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->k:Ljava/lang/reflect/Method;

    const-string v6, "onPause"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->j:Ljava/lang/reflect/Method;

    const-string v6, "getSystemUIView"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->n:Ljava/lang/reflect/Method;

    const-string v6, "getAppRootViewGroup"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->o:Ljava/lang/reflect/Method;

    const-string v2, "setEnabled"

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->m:Ljava/lang/reflect/Method;

    const-string v2, "setSystemUiVisibility"

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->p:Ljava/lang/reflect/Method;

    const-string v2, "showDownButton"

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->q:Ljava/lang/reflect/Method;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->s:Ljava/lang/reflect/Method;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v6, v7}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->t:Ljava/lang/reflect/Method;

    const-string v0, "setSystemUiFlagLightStatusBar"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->r:Ljava/lang/reflect/Method;

    const-string v0, "setPrettyImmersiveStickyTransitions"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->u:Ljava/lang/reflect/Method;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7

    :try_start_4
    const-string v0, "suppressHomeButtonExit"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->v:Ljava/lang/reflect/Method;

    const-string v0, "com.google.android.apps.auto.sdk.vanagon.PhoneSysUiClient$ScreenshotProvider"

    invoke-virtual {v4, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c:Ljava/lang/Class;

    const-string v0, "com.google.android.apps.auto.sdk.vanagon.PhoneSysUiClient$ScreenshotProvider$OnCompleteListener"

    invoke-virtual {v4, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->d:Ljava/lang/Class;

    const-string v0, "setScreenshotProvider"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->w:Ljava/lang/reflect/Method;
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    const-string v2, "Optional method is not loaded."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    :try_start_5
    const-class v0, Landroid/content/Context;

    filled-new-array {v0, v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    filled-new-array {p0, v3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_5
    .catch Ljava/lang/InstantiationException; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/lang/IllegalAccessException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5 .. :try_end_5} :catch_2

    return-object p0

    :catch_2
    move-exception p0

    goto :goto_3

    :catch_3
    move-exception p0

    goto :goto_3

    :catch_4
    move-exception p0

    goto :goto_3

    :catch_5
    move-exception p0

    goto :goto_3

    :catch_6
    move-exception p0

    :goto_3
    const-string v0, "Could not construct control."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/Exception;)Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0

    :catch_7
    move-exception p0

    const-string v0, "Could not retrieve all required methods."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/Exception;)Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0

    :catch_8
    const-string p0, "Could not find CarModeSysUI. Extremely old Android Auto?"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :catch_9
    const-string p0, "Android Auto package not found."

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    return-object v2
.end method

.method private static b(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    const-string v1, "GH.PhoneSysUiClient"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private final c()Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b:Ljava/lang/Object;

    if-nez v0, :cond_0

    const-string v0, "SystemUI not installed"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    :cond_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b:Ljava/lang/Object;

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isAndroidAutoRunning(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "uimode"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/UiModeManager;

    invoke-virtual {v0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.CAR_DOCK"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v1}, Landroid/content/pm/ActivityInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const-string v4, "activityInfo: "

    if-eqz v3, :cond_1

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b(Ljava/lang/String;)V

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const-string v4, "packageName: "

    if-eqz v3, :cond_2

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    const-string p0, "Non-vanagon car dock app installed."

    goto :goto_3

    :cond_4
    :goto_2
    const-string p0, "No car dock app installed."

    :goto_3
    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->b(Ljava/lang/String;)V

    :cond_5
    return v2
.end method


# virtual methods
.method public getActivityRootView()Landroid/view/ViewGroup;
    .locals 1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0
.end method

.method public getSystemRoot()Landroid/view/View;
    .locals 2

    const-string v0, "getSystemRoot()"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->n:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "onConfigurationChanged"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->k:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onCreate(Z)Landroid/view/ViewGroup;
    .locals 1

    const-string v0, "onCreate"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->getActivityRootView()Landroid/view/ViewGroup;

    move-result-object v0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a()Landroid/view/ViewGroup;

    move-result-object p0

    return-object p0
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "onDestroy"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->f:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "onPause"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->j:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "onResume"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->i:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onStart()V
    .locals 2

    const-string v0, "onStart"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->g:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onStop()V
    .locals 2

    const-string v0, "onStop"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->h:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "onWindowFocusChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->l:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAndroidAutoStateListener(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->x:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sget-object v1, Landroid/app/UiModeManager;->ACTION_ENTER_CAR_MODE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v1, Landroid/app/UiModeManager;->ACTION_EXIT_CAR_MODE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->y:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->x:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->y:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_1
    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->x:Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$AndroidAutoStateCallback;

    return-void
.end method

.method public setEnabled(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "setEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a()Landroid/view/ViewGroup;

    :cond_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->m:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setPrettyImmersiveStickyTransitions(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x2a

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "setPrettyImmersiveStickyTransitions: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->u:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setScreenshotProvider(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;)V
    .locals 4

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x17

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "setScreenshotProvider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c:Ljava/lang/Class;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->d:Ljava/lang/Class;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->w:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->c:Ljava/lang/Class;

    new-instance v3, Lcom/google/android/apps/auto/sdk/vanagon/a;

    invoke-direct {v3, p0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/a;-><init>(Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient$ScreenshotProvider;)V

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object p1

    invoke-static {v0, p1, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    :goto_0
    const-string p0, "GH.PhoneSysUiClient"

    const-string p1, "Method is not loaded. no op and return."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setSystemUiVisibility(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "setSystemUiVisibility: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->p:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setTintStatusBarIcons(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "setTintStatusBarIcons: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->r:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public showDownButton(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "showDownButton()"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->q:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public showFacetNavigation(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "showFacetNavigation()"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->s:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public showFacetNavigation(ZII)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "showFacetNavigation()"

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->t:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public suppressHomeButtonExit(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "suppressHomeButtonExit: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->v:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/vanagon/PhoneSysUiClient;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
