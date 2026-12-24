.class public Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LatLng"
.end annotation


# instance fields
.field private a:D

.field private b:D


# direct methods
.method public constructor <init>(DD)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;->a:D

    iput-wide p3, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;->b:D

    return-void
.end method


# virtual methods
.method public getLat()D
    .locals 2

    iget-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;->a:D

    return-wide v0
.end method

.method public getLng()D
    .locals 2

    iget-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion$LatLng;->b:D

    return-wide v0
.end method
