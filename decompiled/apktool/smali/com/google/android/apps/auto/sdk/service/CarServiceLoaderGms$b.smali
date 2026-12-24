.class final Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/car/CarApi$CarConnectionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "b"
.end annotation


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;


# direct methods
.method private constructor <init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;B)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;-><init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V

    return-void
.end method


# virtual methods
.method public final onConnected(I)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$200(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;->onConnected()V

    return-void
.end method

.method public final onDisconnected()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$300(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;->onDisconnected()V

    return-void
.end method
