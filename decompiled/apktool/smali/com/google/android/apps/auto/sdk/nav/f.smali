.class final Lcom/google/android/apps/auto/sdk/nav/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/nav/ClientMode;

.field private synthetic b:Lcom/google/android/apps/auto/sdk/nav/d;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/d;Lcom/google/android/apps/auto/sdk/nav/ClientMode;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/f;->b:Lcom/google/android/apps/auto/sdk/nav/d;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/nav/f;->a:Lcom/google/android/apps/auto/sdk/nav/ClientMode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/f;->b:Lcom/google/android/apps/auto/sdk/nav/d;

    iget-object v0, v0, Lcom/google/android/apps/auto/sdk/nav/d;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/f;->a:Lcom/google/android/apps/auto/sdk/nav/ClientMode;

    invoke-virtual {v0, p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationProviderService;->onAndroidAutoStart(Lcom/google/android/apps/auto/sdk/nav/ClientMode;)V

    return-void
.end method
