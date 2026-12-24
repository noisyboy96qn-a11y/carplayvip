.class public Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;
.super Landroid/widget/ImageButton;

# interfaces
.implements Landroid/widget/Checkable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;,
        Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;,
        Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;
    }
.end annotation


# static fields
.field private static final h:[I


# instance fields
.field private a:Landroid/view/animation/Animation;

.field private b:Landroid/view/animation/Animation;

.field private c:Landroid/graphics/drawable/Drawable;

.field private d:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;

.field private e:Z

.field private f:Z

.field private g:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x10100a0

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->h:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    sget v0, Lcom/google/android/apps/auto/sdk/ui/R$attr;->carButtonStyle:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    sget v0, Lcom/google/android/apps/auto/sdk/ui/R$attr;->carButtonStyle:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->FloatingActionButton:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    :try_start_0
    sget p2, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->FloatingActionButton_focusGainedAnimation:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->a:Landroid/view/animation/Animation;

    :cond_0
    sget p2, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->FloatingActionButton_focusLostAnimation:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->b:Landroid/view/animation/Animation;

    :cond_1
    sget p2, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->FloatingActionButton_buttonType:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;->values()[Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;

    move-result-object p3

    aget-object p2, p3, p2

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->d:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->getContext()Landroid/content/Context;

    move-result-object p3

    iget p4, p2, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;->b:I

    if-nez p4, :cond_2

    const/4 p2, 0x0

    goto :goto_0

    :cond_2
    iget p2, p2, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;->b:I

    invoke-virtual {p3, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    :goto_0
    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->c:Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p0
.end method


# virtual methods
.method public isChecked()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->e:Z

    return p0
.end method

.method public onCreateDrawableState(I)[I
    .locals 2

    sget-object v0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->h:[I

    array-length v1, v0

    add-int/2addr v1, p1

    invoke-super {p0, v1}, Landroid/widget/ImageButton;->onCreateDrawableState(I)[I

    move-result-object p1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1, v0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->mergeDrawableStates([I[I)[I

    :cond_0
    return-object p1
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/widget/ImageButton;->onFocusChanged(ZILandroid/graphics/Rect;)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->a:Landroid/view/animation/Animation;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->startAnimation(Landroid/view/animation/Animation;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->b:Landroid/view/animation/Animation;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_1
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    check-cast p1, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/ImageButton;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget-boolean p1, p1, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;->a:Z

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->setChecked(Z)V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->requestLayout()V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    new-instance v0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;

    invoke-super {p0}, Landroid/widget/ImageButton;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;-><init>(Landroid/os/Parcelable;)V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->isChecked()Z

    move-result p0

    iput-boolean p0, v0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$a;->a:Z

    return-object v0
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 3

    invoke-super {p0, p1}, Landroid/widget/ImageButton;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->b:Landroid/view/animation/Animation;

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->c:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "id: "

    if-eqz v0, :cond_2

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_0
    const-string v0, "FloatingActionButton"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->d:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x7

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "mType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->a:Landroid/view/animation/Animation;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x17

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "mFocusGainedAnimation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->b:Landroid/view/animation/Animation;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x15

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "mFocusLostAnimation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->c:Landroid/graphics/drawable/Drawable;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0xd

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "mBackground: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->e:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "mIsChecked: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->f:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "mIsBroadcasting: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->g:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1a

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "mOnCheckedChangeListener: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method public performClick()Z
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->toggle()V

    invoke-super {p0}, Landroid/widget/ImageButton;->performClick()Z

    move-result p0

    return p0
.end method

.method public setChecked(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->e:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->e:Z

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->refreshDrawableState()V

    iget-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->f:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->f:Z

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->g:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->e:Z

    invoke-interface {p1, p0, v0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;->onCheckedChanged(Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;Z)V

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->f:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public setOnCheckedChangeListener(Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->g:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$OnCheckedChangeListener;

    return-void
.end method

.method public toggle()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->d:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;

    sget-object v1, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;->a:Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton$b;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->e:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/FloatingActionButton;->setChecked(Z)V

    :cond_0
    return-void
.end method
