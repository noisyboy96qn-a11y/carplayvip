.class public abstract Lcom/google/android/apps/auto/sdk/l;
.super Lcom/google/android/a/bgizmo;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/k;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/a/bgizmo;-><init>()V

    const-string v0, "com.google.android.apps.auto.sdk.IMenuAdapter"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/apps/auto/sdk/l;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/apps/auto/sdk/l;->a(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p4

    const/4 v0, 0x1

    if-eqz p4, :cond_0

    return v0

    :cond_0
    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/l;->a(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/l;->f()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_2
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/l;->e()V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/l;->d()V

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/l;->c()V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/l;->b()Z

    move-result p0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p0}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Z)V

    goto :goto_1

    :pswitch_6
    sget-object p1, Lcom/google/android/apps/auto/sdk/MenuItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/MenuItem;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/l;->a(Lcom/google/android/apps/auto/sdk/MenuItem;)V

    :goto_0
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    :pswitch_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/l;->a(I)Lcom/google/android/apps/auto/sdk/MenuItem;

    move-result-object p0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p0}, Lcom/google/android/a/cgizmo;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    goto :goto_1

    :pswitch_8
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/l;->a()I

    move-result p0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
