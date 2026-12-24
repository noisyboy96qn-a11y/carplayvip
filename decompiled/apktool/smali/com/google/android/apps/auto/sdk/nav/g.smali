.class final Lcom/google/android/apps/auto/sdk/nav/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/nav/d;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/d;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/g;->a:Lcom/google/android/apps/auto/sdk/nav/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/g;->a:Lcom/google/android/apps/auto/sdk/nav/d;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->onAndroidAutoStop()V

    return-void
.end method
