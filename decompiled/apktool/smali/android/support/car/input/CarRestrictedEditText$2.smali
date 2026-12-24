.class Landroid/support/car/input/CarRestrictedEditText$2;
.super Landroid/view/inputmethod/InputConnectionWrapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/support/car/input/CarRestrictedEditText;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/support/car/input/CarRestrictedEditText;


# direct methods
.method constructor <init>(Landroid/support/car/input/CarRestrictedEditText;Landroid/view/inputmethod/InputConnection;Z)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-direct {p0, p2, p3}, Landroid/view/inputmethod/InputConnectionWrapper;-><init>(Landroid/view/inputmethod/InputConnection;Z)V

    return-void
.end method


# virtual methods
.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 1

    iget-object v0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {v0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {p0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object p0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/support/car/input/CarRestrictedEditText$KeyListener;->onCommitText(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/InputConnectionWrapper;->commitText(Ljava/lang/CharSequence;I)Z

    move-result p0

    return p0
.end method

.method public deleteSurroundingText(II)Z
    .locals 1

    iget-object v0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {v0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {p0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object p0

    invoke-interface {p0}, Landroid/support/car/input/CarRestrictedEditText$KeyListener;->onDelete()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/InputConnectionWrapper;->deleteSurroundingText(II)Z

    move-result p0

    return p0
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    iget-object v0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {v0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object p0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {p0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-interface {p0, p1}, Landroid/support/car/input/CarRestrictedEditText$KeyListener;->onKeyDown(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Landroid/support/car/input/CarRestrictedEditText$2;->this$0:Landroid/support/car/input/CarRestrictedEditText;

    invoke-static {v0}, Landroid/support/car/input/CarRestrictedEditText;->access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-interface {v0, v2}, Landroid/support/car/input/CarRestrictedEditText$KeyListener;->onKeyUp(I)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result p1

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Landroid/support/car/input/CarRestrictedEditText$2;->commitText(Ljava/lang/CharSequence;I)Z

    :cond_1
    :goto_0
    return v1

    :cond_2
    invoke-super {p0, p1}, Landroid/view/inputmethod/InputConnectionWrapper;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
