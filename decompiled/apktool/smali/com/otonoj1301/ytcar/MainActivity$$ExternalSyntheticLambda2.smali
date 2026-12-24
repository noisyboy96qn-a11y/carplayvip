.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/play/core/install/InstallStateUpdatedListener;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    return-void
.end method


# virtual methods
.method public final onStateUpdate(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    check-cast p1, Lcom/google/android/play/core/install/InstallState;

    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->$r8$lambda$ZG_rfR-k6tlROAHaTWdhp3aE0Ac(Lcom/otonoj1301/ytcar/MainActivity;Lcom/google/android/play/core/install/InstallState;)V

    return-void
.end method
