.class public Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;
.super Lcom/google/android/apps/auto/sdk/nav/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/apps/auto/sdk/nav/e<",
        "Lcom/google/android/apps/auto/sdk/nav/suggestion/c;",
        ">;"
    }
.end annotation


# instance fields
.field private final a:Lcom/google/android/apps/auto/sdk/nav/a;

.field private b:Lcom/google/android/apps/auto/sdk/nav/suggestion/a;

.field private final c:Lcom/google/android/apps/auto/sdk/nav/suggestion/c;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/e;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/i;

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/nav/i;-><init>(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->c:Lcom/google/android/apps/auto/sdk/nav/suggestion/c;

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/a;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a:Lcom/google/android/apps/auto/sdk/nav/a;

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)Lcom/google/android/apps/auto/sdk/nav/a;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a:Lcom/google/android/apps/auto/sdk/nav/a;

    return-object p0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;Lcom/google/android/apps/auto/sdk/nav/suggestion/a;)Lcom/google/android/apps/auto/sdk/nav/suggestion/a;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->b:Lcom/google/android/apps/auto/sdk/nav/suggestion/a;

    return-object p1
.end method


# virtual methods
.method final synthetic a()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->c:Lcom/google/android/apps/auto/sdk/nav/suggestion/c;

    return-object p0
.end method

.method final c()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a:Lcom/google/android/apps/auto/sdk/nav/a;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/a;->a()V

    return-void
.end method

.method public onRequestSuggestionUpdates()V
    .locals 0

    return-void
.end method

.method public onStopSuggestionUpdates()V
    .locals 0

    return-void
.end method

.method public onSuggestionDismissed(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V
    .locals 0

    return-void
.end method

.method public onSuggestionShown(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V
    .locals 0

    return-void
.end method

.method public sendNavigationSuggestions([Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->b()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :cond_1
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->b:Lcom/google/android/apps/auto/sdk/nav/suggestion/a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/a;->a([Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
