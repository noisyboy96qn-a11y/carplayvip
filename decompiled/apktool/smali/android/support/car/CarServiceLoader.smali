.class public abstract Landroid/support/car/CarServiceLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;
    }
.end annotation


# instance fields
.field private final mCallback:Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/support/car/CarServiceLoader;->mContext:Landroid/content/Context;

    iput-object p2, p0, Landroid/support/car/CarServiceLoader;->mCallback:Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    iput-object p3, p0, Landroid/support/car/CarServiceLoader;->mEventHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public abstract connect()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation
.end method

.method public abstract disconnect()V
.end method

.method public abstract getCarConnectionType()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract getCarManager(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method protected getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoader;->mCallback:Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    return-object p0
.end method

.method protected getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoader;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method protected getEventHandler()Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoader;->mEventHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public abstract isConnected()Z
.end method
