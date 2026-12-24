.class public Landroid/support/car/input/CarRestrictedEditText;
.super Landroid/widget/EditText;

# interfaces
.implements Landroid/support/car/input/CarEditable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/input/CarRestrictedEditText$KeyListener;
    }
.end annotation


# static fields
.field private static final SELECTION_CLAMPING_ENABLED:Z


# instance fields
.field private mCarEditableListener:Landroid/support/car/input/CarEditableListener;

.field private mCursorClamped:Z

.field private mLastSelEnd:I

.field private mLastSelStart:I

.field private mListener:Landroid/support/car/input/CarRestrictedEditText$KeyListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mLastSelEnd:I

    iput p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mLastSelStart:I

    invoke-virtual {p0}, Landroid/support/car/input/CarRestrictedEditText;->getInputType()I

    move-result p2

    const/high16 v0, 0x80000

    or-int/2addr p2, v0

    invoke-virtual {p0, p2}, Landroid/support/car/input/CarRestrictedEditText;->setInputType(I)V

    invoke-virtual {p0, p1}, Landroid/support/car/input/CarRestrictedEditText;->setTextIsSelectable(Z)V

    invoke-virtual {p0}, Landroid/support/car/input/CarRestrictedEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/support/car/input/CarRestrictedEditText;->setSelection(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mCursorClamped:Z

    new-instance p1, Landroid/support/car/input/CarRestrictedEditText$1;

    invoke-direct {p1, p0}, Landroid/support/car/input/CarRestrictedEditText$1;-><init>(Landroid/support/car/input/CarRestrictedEditText;)V

    invoke-virtual {p0, p1}, Landroid/support/car/input/CarRestrictedEditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method static synthetic access$000(Landroid/support/car/input/CarRestrictedEditText;)Landroid/support/car/input/CarRestrictedEditText$KeyListener;
    .locals 0

    iget-object p0, p0, Landroid/support/car/input/CarRestrictedEditText;->mListener:Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    return-object p0
.end method


# virtual methods
.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 2

    new-instance v0, Landroid/support/car/input/CarRestrictedEditText$2;

    invoke-super {p0, p1}, Landroid/widget/EditText;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Landroid/support/car/input/CarRestrictedEditText$2;-><init>(Landroid/support/car/input/CarRestrictedEditText;Landroid/view/inputmethod/InputConnection;Z)V

    return-object v0
.end method

.method protected onSelectionChanged(II)V
    .locals 3

    iget-object v0, p0, Landroid/support/car/input/CarRestrictedEditText;->mCarEditableListener:Landroid/support/car/input/CarEditableListener;

    if-eqz v0, :cond_0

    iget v1, p0, Landroid/support/car/input/CarRestrictedEditText;->mLastSelStart:I

    iget v2, p0, Landroid/support/car/input/CarRestrictedEditText;->mLastSelEnd:I

    invoke-interface {v0, v1, v2, p1, p2}, Landroid/support/car/input/CarEditableListener;->onUpdateSelection(IIII)V

    :cond_0
    iput p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mLastSelStart:I

    iput p2, p0, Landroid/support/car/input/CarRestrictedEditText;->mLastSelEnd:I

    return-void
.end method

.method public setCarEditableListener(Landroid/support/car/input/CarEditableListener;)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mCarEditableListener:Landroid/support/car/input/CarEditableListener;

    return-void
.end method

.method public setInputEnabled(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mCursorClamped:Z

    return-void
.end method

.method public setKeyListener(Landroid/support/car/input/CarRestrictedEditText$KeyListener;)V
    .locals 0

    iput-object p1, p0, Landroid/support/car/input/CarRestrictedEditText;->mListener:Landroid/support/car/input/CarRestrictedEditText$KeyListener;

    return-void
.end method

.method public startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
