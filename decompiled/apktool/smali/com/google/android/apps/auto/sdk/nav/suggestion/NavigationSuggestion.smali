.class public Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;
.super Lcom/google/android/apps/auto/sdk/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;,
        Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;,
        Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Traffic;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Landroid/content/Intent;

.field private b:Ljava/lang/CharSequence;

.field private c:Ljava/lang/CharSequence;

.field private d:Ljava/lang/CharSequence;

.field private e:Ljava/lang/CharSequence;

.field private f:I

.field private g:D

.field private h:D

.field private i:I

.field private j:[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/b;

    const-class v1, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/b;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iput-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->g:D

    iput-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->h:D

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;D)D
    .locals 0

    iput-wide p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->g:D

    return-wide p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->f:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a:Landroid/content/Intent;

    return-object p0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Landroid/content/Intent;)Landroid/content/Intent;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a:Landroid/content/Intent;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->d:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;)[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->j:[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    return-object p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;D)D
    .locals 0

    iput-wide p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->h:D

    return-wide p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->i:I

    return p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->d:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->c:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic d(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->e:Ljava/lang/CharSequence;

    return-object p1
.end method


# virtual methods
.method public getAddress()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->d:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getFormattedTimeToDestination()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->e:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getLatLng()Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;
    .locals 5

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    iget-wide v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->g:D

    iget-wide v3, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->h:D

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;-><init>(DD)V

    return-object v0
.end method

.method public getName()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getNavigationIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a:Landroid/content/Intent;

    return-object p0
.end method

.method public getRoute()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->c:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getSecondsToDestination()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->f:I

    return p0
.end method

.method public getTraffic()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->i:I

    return p0
.end method

.method public getWaypoints()[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->j:[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    return-object p0
.end method

.method public hasLatLng()Z
    .locals 4

    iget-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->g:D

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->h:D

    cmpl-double p0, v0, v2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected readFromBundle(Landroid/os/Bundle;)V
    .locals 9

    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b:Ljava/lang/CharSequence;

    const-string v0, "route"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->c:Ljava/lang/CharSequence;

    const-string v0, "intent"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a:Landroid/content/Intent;

    const-string v0, "address"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->d:Ljava/lang/CharSequence;

    const-string v0, "lat"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->g:D

    const-string v0, "lng"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->h:D

    const-string v0, "sec_to_dest"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->f:I

    const-string v0, "formatted_tta"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->e:Ljava/lang/CharSequence;

    const-string v0, "waypoints"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getDoubleArray(Ljava/lang/String;)[D

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    array-length v1, v0

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    div-int/lit8 v3, v3, 0x2

    if-ge v2, v3, :cond_1

    new-instance v3, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    mul-int/lit8 v4, v2, 0x2

    aget-wide v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    aget-wide v7, v0, v4

    invoke-direct {v3, v5, v6, v7, v8}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;-><init>(DD)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_1
    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->j:[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    const-string v0, "traffic"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->i:I

    return-void
.end method

.method protected writeToBundle(Landroid/os/Bundle;)V
    .locals 6

    const-string v0, "name"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v0, "route"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->c:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v0, "intent"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a:Landroid/content/Intent;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "address"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->d:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v0, "lat"

    iget-wide v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->g:D

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "lng"

    iget-wide v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->h:D

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "formatted_tta"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->e:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v0, "sec_to_dest"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->f:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->j:[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    array-length v1, v0

    shl-int/lit8 v1, v1, 0x1

    new-array v1, v1, [D

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    mul-int/lit8 v3, v2, 0x2

    aget-object v4, v0, v2

    invoke-virtual {v4}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;->getLat()D

    move-result-wide v4

    aput-wide v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    aget-object v4, v0, v2

    invoke-virtual {v4}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;->getLng()D

    move-result-wide v4

    aput-wide v4, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_1
    const-string v1, "waypoints"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putDoubleArray(Ljava/lang/String;[D)V

    const-string v0, "traffic"

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->i:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
