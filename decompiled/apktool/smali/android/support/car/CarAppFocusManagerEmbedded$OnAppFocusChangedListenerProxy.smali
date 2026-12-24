.class Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/CarAppFocusManagerEmbedded;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OnAppFocusChangedListenerProxy"
.end annotation


# instance fields
.field private final mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;

.field private final mManager:Landroid/support/car/CarAppFocusManager;


# direct methods
.method constructor <init>(Landroid/support/car/CarAppFocusManager;Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;->mManager:Landroid/support/car/CarAppFocusManager;

    iput-object p2, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;->mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;

    return-void
.end method


# virtual methods
.method public onAppFocusChanged(IZ)V
    .locals 1

    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;->mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusChangedListenerProxy;->mManager:Landroid/support/car/CarAppFocusManager;

    invoke-interface {v0, p0, p1, p2}, Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;->onAppFocusChanged(Landroid/support/car/CarAppFocusManager;IZ)V

    return-void
.end method
