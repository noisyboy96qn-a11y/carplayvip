.class public Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;
.super Lcom/google/android/apps/auto/sdk/a;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:I

.field private b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/b;

    const-class v1, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/b;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/a;-><init>()V

    if-gt p1, p2, :cond_1

    if-lez p1, :cond_0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->a:I

    iput p2, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->b:I

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Min version was <= 0. Min version must be > 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Min version was greater than max version. Min version must be less than max version"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getMaxVersion()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->b:I

    return p0
.end method

.method public getMinVersion()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->a:I

    return p0
.end method

.method protected readFromBundle(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "MIN_VERSION"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->a:I

    const-string v0, "MAX_VERSION"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->b:I

    return-void
.end method

.method protected writeToBundle(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "MIN_VERSION"

    iget v1, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->a:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "MAX_VERSION"

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderConfig;->b:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
