.class final Lcom/google/android/apps/auto/sdk/nav/i;
.super Lcom/google/android/apps/auto/sdk/nav/suggestion/d;


# instance fields
.field final synthetic a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)Lcom/google/android/apps/auto/sdk/nav/a;

    move-result-object v0

    new-instance v1, Lcom/google/android/apps/auto/sdk/nav/l;

    invoke-direct {v1, p0}, Lcom/google/android/apps/auto/sdk/nav/l;-><init>(Lcom/google/android/apps/auto/sdk/nav/i;)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)Lcom/google/android/apps/auto/sdk/nav/a;

    move-result-object v0

    new-instance v1, Lcom/google/android/apps/auto/sdk/nav/j;

    invoke-direct {v1, p0, p1}, Lcom/google/android/apps/auto/sdk/nav/j;-><init>(Lcom/google/android/apps/auto/sdk/nav/i;Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Lcom/google/android/apps/auto/sdk/nav/suggestion/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-static {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;Lcom/google/android/apps/auto/sdk/nav/suggestion/a;)Lcom/google/android/apps/auto/sdk/nav/suggestion/a;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)Lcom/google/android/apps/auto/sdk/nav/a;

    move-result-object v0

    new-instance v1, Lcom/google/android/apps/auto/sdk/nav/m;

    invoke-direct {v1, p0}, Lcom/google/android/apps/auto/sdk/nav/m;-><init>(Lcom/google/android/apps/auto/sdk/nav/i;)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;)Lcom/google/android/apps/auto/sdk/nav/a;

    move-result-object v0

    new-instance v1, Lcom/google/android/apps/auto/sdk/nav/k;

    invoke-direct {v1, p0, p1}, Lcom/google/android/apps/auto/sdk/nav/k;-><init>(Lcom/google/android/apps/auto/sdk/nav/i;Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method
