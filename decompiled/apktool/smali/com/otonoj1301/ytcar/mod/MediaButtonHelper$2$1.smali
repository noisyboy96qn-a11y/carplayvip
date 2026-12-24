.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2$1;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2$1;->val$dialog:Landroid/app/Dialog;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2$1;->this$0:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 149
    iget-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$2$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 150
    return-void
.end method
