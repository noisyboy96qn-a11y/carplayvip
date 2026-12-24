.class public final Lcom/google/android/apps/auto/sdk/j;
.super Lcom/google/android/a/agizmo;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/i;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 1

    const-string v0, "com.google.android.apps.auto.sdk.IImeController"

    invoke-direct {p0, p1, v0}, Lcom/google/android/a/agizmo;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/apps/auto/sdk/g;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/j;->a_()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/IInterface;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/apps/auto/sdk/j;->b(ILandroid/os/Parcel;)V

    return-void
.end method
