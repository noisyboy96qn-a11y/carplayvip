.class public abstract Lcom/google/android/apps/auto/sdk/nav/suggestion/d;
.super Lcom/google/android/a/bgizmo;

# interfaces
.implements Lcom/google/android/apps/auto/sdk/nav/suggestion/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/a/bgizmo;-><init>()V

    const-string v0, "com.google.android.apps.auto.sdk.nav.suggestion.INavigationSuggestionManager"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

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

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->a(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p3

    const/4 p4, 0x1

    if-eqz p3, :cond_0

    return p4

    :cond_0
    if-eq p1, p4, :cond_5

    const/4 p3, 0x2

    if-eq p1, p3, :cond_4

    const/4 p3, 0x3

    if-eq p1, p3, :cond_3

    const/4 p3, 0x4

    if-eq p1, p3, :cond_2

    const/4 p3, 0x5

    if-eq p1, p3, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    sget-object p1, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->b()V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->a()V

    goto :goto_1

    :cond_4
    sget-object p1, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/a/cgizmo;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V

    goto :goto_1

    :cond_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    if-nez p1, :cond_6

    const/4 p1, 0x0

    goto :goto_0

    :cond_6
    const-string p2, "com.google.android.apps.auto.sdk.nav.suggestion.INavigationSuggestionCallback"

    invoke-interface {p1, p2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p2

    instance-of p3, p2, Lcom/google/android/apps/auto/sdk/nav/suggestion/a;

    if-eqz p3, :cond_7

    move-object p1, p2

    check-cast p1, Lcom/google/android/apps/auto/sdk/nav/suggestion/a;

    goto :goto_0

    :cond_7
    new-instance p2, Lcom/google/android/apps/auto/sdk/nav/suggestion/b;

    invoke-direct {p2, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/b;-><init>(Landroid/os/IBinder;)V

    move-object p1, p2

    :goto_0
    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/d;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/a;)V

    :goto_1
    return p4
.end method
