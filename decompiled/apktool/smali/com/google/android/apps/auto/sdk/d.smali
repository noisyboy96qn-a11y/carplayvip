.class public abstract Lcom/google/android/apps/auto/sdk/d;
.super Lcom/google/android/a/bgizmo;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/a/bgizmo;-><init>()V

    const-string v0, "com.google.android.apps.auto.sdk.IDrawerCallback"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/apps/auto/sdk/d;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/apps/auto/sdk/d;->a(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p2

    const/4 p4, 0x1

    if-eqz p2, :cond_0

    return p4

    :cond_0
    if-eq p1, p4, :cond_4

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2

    const/4 p2, 0x4

    if-eq p1, p2, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/d;->d()V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/d;->c()V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/d;->b()V

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/d;->a()V

    :goto_0
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return p4
.end method
