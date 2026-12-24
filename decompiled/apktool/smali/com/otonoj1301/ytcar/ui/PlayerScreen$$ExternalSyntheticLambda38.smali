.class public final synthetic Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda38;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda38;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->handleMediaKey(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
