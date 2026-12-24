.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ScrollView;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ScrollView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;->f$0:Landroid/widget/ScrollView;

    iput p2, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;->f$0:Landroid/widget/ScrollView;

    iget p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;->f$1:I

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$restoreBookmarkScroll$0(Landroid/widget/ScrollView;I)V

    return-void
.end method
