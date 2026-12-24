.class public final synthetic Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;

.field public final synthetic f$1:Lcom/otonoj1301/ytcar/account/ActivationClient$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;->f$0:Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;->f$1:Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;->f$0:Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;->f$1:Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/account/ActivationClient;->lambda$verify$2(Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V

    return-void
.end method
