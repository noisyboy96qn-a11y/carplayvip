.class Landroid/support/car/input/CarRestrictedEditText$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/support/car/input/CarRestrictedEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/support/car/input/CarRestrictedEditText;


# direct methods
.method constructor <init>(Landroid/support/car/input/CarRestrictedEditText;)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/input/CarRestrictedEditText$1;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    iget-object p1, p0, Landroid/support/car/input/CarRestrictedEditText$1;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {p1}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    iget-object p0, p0, Landroid/support/car/input/CarRestrictedEditText$1;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {p0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object p0

    invoke-interface {p0}, Landroid/support/car/input/CarRestrictedEditText$KeyListener;->onCloseKeyboard()V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
