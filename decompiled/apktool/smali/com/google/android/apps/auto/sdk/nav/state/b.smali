.class public final Lcom/google/android/apps/auto/sdk/nav/state/b;
.super Lcom/google/android/a/agizmo;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/nav/state/a;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 1

    const-string v0, "com.google.android.apps.auto.sdk.nav.state.INavigationStateCallback"

    invoke-direct {p0, p1, v0}, Lcom/google/android/a/agizmo;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x3

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/state/b;->a_()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/nav/state/b;->a(ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object p0

    sget-object v0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p0, v0}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;

    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    return-object v0
.end method

.method public final a(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/state/b;->a_()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/apps/auto/sdk/nav/state/b;->c(ILandroid/os/Parcel;)V

    return-void
.end method

.method public final a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/state/b;->a_()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/apps/auto/sdk/nav/state/b;->c(ILandroid/os/Parcel;)V

    return-void
.end method
