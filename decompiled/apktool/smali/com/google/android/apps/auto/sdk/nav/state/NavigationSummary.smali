.class public Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;
.super Lcom/google/android/apps/auto/sdk/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$Builder;,
        Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$NavigationStatus;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:I

.field private b:Ljava/lang/CharSequence;

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/b;

    const-class v1, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/b;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->c:I

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->b:Ljava/lang/CharSequence;

    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->c:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->b:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->a:I

    return p1
.end method


# virtual methods
.method public getFormattedDestinationEta()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->b:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getNavigationStatus()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->a:I

    return p0
.end method

.method public getSecondsToDestination()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->c:I

    return p0
.end method

.method public hasSecondsToDestination()Z
    .locals 1

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->c:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected readFromBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "formatted_eta"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->b:Ljava/lang/CharSequence;

    const-string v0, "sec_to_dest"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->c:I

    const-string v0, "nav_status"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->a:I

    return-void
.end method

.method protected writeToBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "formatted_eta"

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->b:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v0, "sec_to_dest"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->c:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "nav_status"

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;->a:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
