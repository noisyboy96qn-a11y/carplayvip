.class public Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    return-void
.end method


# virtual methods
.method public build()Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->c(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed to provide address and destination name. Must provide either  address or name."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed to provide navigation intent"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setAddress(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setFormattedTimeToDestination(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->d(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setLatLng(DD)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-wide v0, 0x4056800000000000L    # 90.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_1

    const-wide v0, -0x3fa9800000000000L    # -90.0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_1

    const-wide v0, 0x4066800000000000L    # 180.0

    cmpl-double v0, p3, v0

    if-gtz v0, :cond_0

    const-wide v0, -0x3f99800000000000L    # -180.0

    cmpg-double v0, p3, v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1, p2}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;D)D

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {p1, p3, p4}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;D)D

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const/16 p2, 0x31

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p2, "Invalid longitude value: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const/16 p4, 0x30

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p4, "Invalid latitude value: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setName(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setNavigationIntent(Landroid/content/Intent;)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Landroid/content/Intent;)Landroid/content/Intent;

    return-object p0
.end method

.method public setRoute(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->c(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setSecondsToDestination(I)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;I)I

    return-object p0
.end method

.method public setTraffic(I)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Traffic must be one of [Traffic.LIGHT, Traffic.MEDIUM, Traffic.HEAVY, Traffic.UNKNOWN]"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->b(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;I)I

    return-object p0
.end method

.method public setWaypoints([Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;)Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;->a(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;)[Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;

    return-object p0
.end method
