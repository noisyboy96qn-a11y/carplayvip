.class public abstract Lcom/google/android/gms/car/d;
.super Landroid/app/Service;

# interfaces
.implements Lcom/google/android/gms/car/CarActivityServiceProxy$ServiceCallbacks;


# instance fields
.field private a:Lcom/google/android/gms/car/CarActivityServiceProxy;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    invoke-interface {p0, p1, p2, p3}, Lcom/google/android/gms/car/CarActivityServiceProxy;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public abstract getCarActivity()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/google/android/gms/car/c;",
            ">;"
        }
    .end annotation
.end method

.method public getHandledConfigChanges()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarActivityServiceProxy;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarActivityServiceProxy;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate()V
    .locals 2

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    iget-object v0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Lcom/google/android/gms/car/a;

    invoke-direct {v0}, Lcom/google/android/gms/car/a;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/android/gms/car/a;->a(Landroid/content/Context;)Lcom/google/android/gms/car/CarActivityServiceProxy;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;
    :try_end_0
    .catch Lcom/google/android/gms/car/b; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "CAR.PROJECTION"

    const-string v1, "Error loading car activity host"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    :goto_0
    invoke-interface {v0, p0, p0}, Lcom/google/android/gms/car/CarActivityServiceProxy;->onCreate(Landroid/app/Service;Lcom/google/android/gms/car/CarActivityServiceProxy$ServiceCallbacks;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    invoke-interface {v0}, Lcom/google/android/gms/car/CarActivityServiceProxy;->onDestroy()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarActivityServiceProxy;->onLowMemory()V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/car/d;->a:Lcom/google/android/gms/car/CarActivityServiceProxy;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarActivityServiceProxy;->onUnbind(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method
