.class public Lcom/google/android/apps/auto/sdk/service/CarVendorExtensionManagerLoader;
.super Ljava/lang/Object;


# static fields
.field public static final VENDOR_EXTENSION_LOADER_SERVICE:Ljava/lang/String; = "vec_loader"


# instance fields
.field private a:Lcom/google/android/gms/car/CarApi;


# direct methods
.method protected constructor <init>(Lcom/google/android/gms/car/CarApi;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/CarVendorExtensionManagerLoader;->a:Lcom/google/android/gms/car/CarApi;

    return-void
.end method


# virtual methods
.method public getManager(Ljava/lang/String;)Lcom/google/android/apps/auto/sdk/service/vec/CarVendorExtensionManager;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/google/android/apps/auto/sdk/service/vec/a;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarVendorExtensionManagerLoader;->a:Lcom/google/android/gms/car/CarApi;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarApi;->getVendorExtensionManager(Ljava/lang/String;)Lcom/google/android/gms/car/CarVendorExtensionManager;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/service/vec/a;-><init>(Lcom/google/android/gms/car/CarVendorExtensionManager;)V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotSupportedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :catch_1
    const/4 p0, 0x0

    return-object p0
.end method
