.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ScrollView;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;->f$0:Landroid/widget/ScrollView;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;->f$0:Landroid/widget/ScrollView;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;->f$1:Landroid/view/View;

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showDonateQr$7(Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method
