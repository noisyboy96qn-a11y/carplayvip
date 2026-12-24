.class public Lcom/google/android/apps/auto/sdk/nav/d;
.super Lcom/google/android/a/bgizmo;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/nav/c;


# instance fields
.field final synthetic a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/a/bgizmo;-><init>()V

    const-string v0, "com.google.android.apps.auto.sdk.nav.INavigationProvider"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/apps/auto/sdk/nav/d;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/d;-><init>()V

    return-void
.end method

.method private a(Lcom/google/android/apps/auto/sdk/nav/e;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/android/apps/auto/sdk/nav/e<",
            "TT;>;)TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->e()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/nav/e;->a()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private e()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->b(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, "GH.NavProviderService"

    const/4 v1, 0x5

    invoke-static {p0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "GH.NavProviderService"

    const-string v1, "Navigation client is not yet registered. Call registerClient() first"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :cond_1
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public a()Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {v1}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getMinSupportedVersion()I

    move-result v1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getMaxSupportedVersion()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;-><init>(II)V

    return-object v0
.end method

.method public a(Lcom/google/android/apps/auto/sdk/nav/ClientMode;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->e()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)Lcom/google/android/apps/auto/sdk/nav/a;

    move-result-object v0

    new-instance v1, Lcom/google/android/apps/auto/sdk/nav/f;

    invoke-direct {v1, p0, p1}, Lcom/google/android/apps/auto/sdk/nav/f;-><init>(Lcom/google/android/apps/auto/sdk/nav/d;Lcom/google/android/apps/auto/sdk/nav/ClientMode;)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-static {v1, p1}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;)Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {v2}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getNavigationStateManager()Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getNavigationSuggestionManager()Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object p0, v1

    check-cast p0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    if-ge v2, p0, :cond_1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/google/android/apps/auto/sdk/nav/e;

    if-eqz v3, :cond_0

    invoke-virtual {v3, p1}, Lcom/google/android/apps/auto/sdk/nav/e;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;)V

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public b()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->e()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;)Lcom/google/android/apps/auto/sdk/nav/a;

    move-result-object v0

    new-instance v1, Lcom/google/android/apps/auto/sdk/nav/g;

    invoke-direct {v1, p0}, Lcom/google/android/apps/auto/sdk/nav/g;-><init>(Lcom/google/android/apps/auto/sdk/nav/d;)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/nav/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c()Lcom/google/android/apps/auto/sdk/nav/state/c;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getNavigationStateManager()Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/android/apps/auto/sdk/nav/d;->a(Lcom/google/android/apps/auto/sdk/nav/e;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/apps/auto/sdk/nav/state/c;

    return-object p0
.end method

.method public d()Lcom/google/android/apps/auto/sdk/nav/suggestion/c;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->getNavigationSuggestionManager()Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/android/apps/auto/sdk/nav/d;->a(Lcom/google/android/apps/auto/sdk/nav/e;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/c;

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/apps/auto/sdk/nav/d;->a(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p4

    const/4 v0, 0x1

    if-eqz p4, :cond_0

    return v0

    :cond_0
    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->d()Lcom/google/android/apps/auto/sdk/nav/suggestion/c;

    move-result-object p0

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->c()Lcom/google/android/apps/auto/sdk/nav/state/c;

    move-result-object p0

    :goto_0
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p0}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/IInterface;)V

    goto :goto_2

    :pswitch_2
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->b()V

    goto :goto_1

    :pswitch_3
    sget-object p1, Lcom/google/android/apps/auto/sdk/nav/ClientMode;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/nav/ClientMode;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/d;->a(Lcom/google/android/apps/auto/sdk/nav/ClientMode;)V

    goto :goto_2

    :pswitch_4
    sget-object p1, Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/d;->a(Lcom/google/android/apps/auto/sdk/nav/NavigationClientConfig;)V

    :goto_1
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_2

    :pswitch_5
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/d;->a()Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;

    move-result-object p0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p0}, Lcom/google/android/a/cgizmo;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    :goto_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
