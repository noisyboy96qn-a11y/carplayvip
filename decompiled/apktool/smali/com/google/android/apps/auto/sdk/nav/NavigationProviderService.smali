.class public abstract Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;
.super Landroid/app/Service;


# static fields
.field public static final NAV_PROVIDER_CATEGORY:Ljava/lang/String; = "com.google.android.car.category.NAVIGATION_PROVIDER"


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

.field private final b:Lcom/google/android/apps/auto/sdk/nav/a;

.field private final c:Lcom/google/android/apps/auto/sdk/nav/d;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/a;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->b:Lcom/google/android/apps/auto/sdk/nav/a;

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/d;

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/nav/d;-><init>(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->c:Lcom/google/android/apps/auto/sdk/nav/d;

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;)Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)Lcom/google/android/apps/auto/sdk/nav/a;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->b:Lcom/google/android/apps/auto/sdk/nav/a;

    return-object p0
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    return-object p0
.end method


# virtual methods
.method public getClientConfig()Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected abstract getMaxSupportedVersion()I
.end method

.method protected abstract getMinSupportedVersion()I
.end method

.method protected getNavigationStateManager()Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getNavigationSuggestionManager()Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected onAndroidAutoStart(Lcom/google/android/apps/auto/sdk/nav/ClientMode;)V
    .locals 0

    return-void
.end method

.method protected onAndroidAutoStop()V
    .locals 0

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->c:Lcom/google/android/apps/auto/sdk/nav/d;

    return-object p0
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getNavigationSuggestionManager()Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getNavigationSuggestionManager()Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->c()V

    :cond_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->b:Lcom/google/android/apps/auto/sdk/nav/a;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/a;->a()V

    return-void
.end method
