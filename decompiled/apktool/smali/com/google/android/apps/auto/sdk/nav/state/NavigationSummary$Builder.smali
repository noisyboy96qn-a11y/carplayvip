.class public Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;-><init>()V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    return-void
.end method


# virtual methods
.method public build()Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    return-object p0
.end method

.method public setFormattedDestinationEta(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->a(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setNavigationStatus(I)Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid navigation status value"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->b(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;I)I

    return-object p0
.end method

.method public setSecondsToDestination(I)Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;->a:Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    invoke-static {v0, p1}, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->a(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;I)I

    return-object p0
.end method
