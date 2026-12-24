.class Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/car/CarAppFocusManagerEmbedded;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OnAppFocusOwnershipCallbackProxy"
.end annotation


# instance fields
.field private final mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

.field private final mManager:Landroid/support/car/CarAppFocusManager;


# direct methods
.method constructor <init>(Landroid/support/car/CarAppFocusManager;Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;->mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    iput-object p1, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;->mManager:Landroid/support/car/CarAppFocusManager;

    return-void
.end method


# virtual methods
.method public onAppFocusOwnershipGranted(I)V
    .locals 1

    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;->mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;->mManager:Landroid/support/car/CarAppFocusManager;

    invoke-interface {v0, p0, p1}, Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;->onAppFocusOwnershipGranted(Landroid/support/car/CarAppFocusManager;I)V

    return-void
.end method

.method public onAppFocusOwnershipLost(I)V
    .locals 1

    iget-object v0, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;->mListener:Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    iget-object p0, p0, Landroid/support/car/CarAppFocusManagerEmbedded$OnAppFocusOwnershipCallbackProxy;->mManager:Landroid/support/car/CarAppFocusManager;

    invoke-interface {v0, p0, p1}, Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;->onAppFocusOwnershipLost(Landroid/support/car/CarAppFocusManager;I)V

    return-void
.end method
