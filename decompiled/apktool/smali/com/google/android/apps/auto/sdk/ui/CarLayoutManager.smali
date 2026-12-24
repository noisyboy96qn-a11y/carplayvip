.class public Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;
.super Landroidx/recyclerview/widget/RecyclerView$LayoutManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;,
        Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;
    }
.end annotation


# static fields
.field public static final ROW_OFFSET_MODE_INDIVIDUAL:I = 0x0

.field public static final ROW_OFFSET_MODE_PAGE:I = 0x1


# instance fields
.field private final a:Landroid/view/animation/AccelerateInterpolator;

.field private final b:Landroid/content/Context;

.field private c:Z

.field private d:I

.field private e:I

.field private f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

.field private g:Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;

.field private h:I

.field private i:Z

.field private j:I

.field private k:I

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private p:I

.field private q:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Landroid/view/View;",
            "Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;",
            ">;"
        }
    .end annotation
.end field

.field private r:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;-><init>()V

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a:Landroid/view/animation/AccelerateInterpolator;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->c:Z

    const/4 v1, 0x1

    iput v1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->d:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->e:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    const/4 v2, -0x1

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->m:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->n:I

    iput v1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->o:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->p:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->r:I

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b:Landroid/content/Context;

    return-void
.end method

.method private a(I)I
    .locals 6

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    :goto_0
    if-lez p1, :cond_3

    add-int/lit8 v2, p1, -0x1

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1

    return p1

    :cond_1
    invoke-virtual {p0, v3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v3, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v4, v3

    sub-int v3, v1, v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v5

    sub-int/2addr v3, v5

    if-ge v4, v3, :cond_2

    return p1

    :cond_2
    move p1, v2

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b:Landroid/content/Context;

    return-object p0
.end method

.method private final a(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroid/view/View;I)Landroid/view/View;
    .locals 7

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v0

    if-nez p3, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p3, v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    :goto_0
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v2

    const/4 p1, 0x0

    invoke-virtual {p0, v2, p1, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingLeft()I

    move-result v3

    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I

    add-int/2addr v3, v4

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v4

    if-nez p3, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    iget v1, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr p2, v1

    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    sub-int/2addr p2, v0

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v0

    sub-int v0, p2, v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result p2

    iget v1, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v1, p2

    iget p2, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    add-int v0, v1, p2

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result p2

    add-int/2addr p2, v0

    :goto_1
    move v6, p2

    add-int v5, v4, v3

    move-object v1, p0

    move v4, v0

    invoke-virtual/range {v1 .. v6}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    if-nez p3, :cond_3

    invoke-virtual {v1, v2, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->addView(Landroid/view/View;I)V

    return-object v2

    :cond_3
    invoke-virtual {v1, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->addView(Landroid/view/View;)V

    return-object v2
.end method

.method private final a()V
    .locals 9

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    const-string v1, "CarLayoutManager"

    if-nez v0, :cond_0

    const/4 p0, 0x3

    invoke-static {v1, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, ":: updatePageBreakPosition getChildCount: 0"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x2

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, ":: #BEFORE updatePageBreakPositions mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChild()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    const-string p0, "Unable to update anchor positions. There is no anchor position."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v3, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v2

    sub-int/2addr v2, v3

    iget v4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_3

    const/high16 v4, -0x80000000

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v4, v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int v4, v5, v4

    :goto_0
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v3, v5, v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, ":: #MID updatePageBreakPositions topMargin:%s, anchorTop:%s mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v3

    iget v5, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    if-ge v2, v3, :cond_5

    iput v5, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    :goto_1
    invoke-direct {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b(I)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    goto :goto_2

    :cond_5
    if-lez v5, :cond_6

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v2

    if-lt v4, v2, :cond_6

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-direct {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(I)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    goto :goto_2

    :cond_6
    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-direct {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(I)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    goto :goto_1

    :goto_2
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, ":: #AFTER updatePageBreakPositions mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    return-void
.end method

.method private final a(Landroid/view/View;F)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->q:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;

    if-nez v0, :cond_0

    new-instance v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;-><init>(B)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->setFillEnabled(Z)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->setFillAfter(Z)V

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->setDuration(J)V

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->q:Landroid/util/LruCache;

    invoke-virtual {p0, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget p0, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->a:F

    cmpl-float p0, p0, p2

    if-nez p0, :cond_1

    return-void

    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->reset()V

    iput p2, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->a:F

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->setStartTime(J)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$b;->startNow()V

    return-void
.end method

.method private final a(Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;I)Z
    .locals 5

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p3, :cond_0

    if-nez v0, :cond_1

    return v1

    :cond_0
    if-ne p3, v2, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I

    move-result p1

    sub-int/2addr p1, v2

    if-lt v0, p1, :cond_1

    return v1

    :cond_1
    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    if-eqz p1, :cond_3

    if-nez p3, :cond_2

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;->getTargetPosition()I

    move-result p1

    if-lt v0, p1, :cond_2

    return v2

    :cond_2
    if-ne p3, v2, :cond_3

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;->getTargetPosition()I

    move-result p1

    if-gt v0, p1, :cond_3

    return v2

    :cond_3
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFocusedChild()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result p1

    if-nez p3, :cond_4

    add-int/lit8 v3, p1, -0x2

    if-lt v0, v3, :cond_4

    return v2

    :cond_4
    if-ne p3, v2, :cond_5

    add-int/lit8 p1, p1, 0x2

    if-gt v0, p1, :cond_5

    return v2

    :cond_5
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    iget v3, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result p2

    iget p1, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    if-nez p3, :cond_6

    sub-int/2addr v0, v3

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge v0, v3, :cond_6

    return v1

    :cond_6
    if-ne p3, v2, :cond_7

    sub-int/2addr p2, p1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingBottom()I

    move-result p0

    sub-int/2addr p1, p0

    if-le p2, p1, :cond_7

    return v1

    :cond_7
    return v2
.end method

.method private final b()I
    .locals 3

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->n:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v1

    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    if-nez v0, :cond_2

    const-string v0, "CarLayoutManager"

    const-string v1, "The sample view has a height of 0. Returning a dummy value for now that won\'t be cached."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/google/android/apps/auto/sdk/ui/R$dimen;->car_sample_row_height:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_2
    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->n:I

    return v0
.end method

.method private b(I)I
    .locals 7

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    move v2, p1

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getItemCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_4

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0, v3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v4, v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v5, v4

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v4

    sub-int v6, v1, v0

    add-int/2addr v4, v6

    if-le v5, v4, :cond_3

    if-ne v2, p1, :cond_2

    return v3

    :cond_2
    return v2

    :cond_3
    move v2, v3

    goto :goto_0

    :cond_4
    return v2

    :cond_5
    return p1
.end method

.method private final c()I
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingBottom()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public canScrollVertically()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public computeVerticalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b()I

    move-result v0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->c()I

    move-result p0

    div-int/2addr p0, v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I

    move-result v0

    const/16 v1, 0x3e8

    if-gt v0, p0, :cond_1

    return v1

    :cond_1
    mul-int/2addr p0, v1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I

    move-result p1

    div-int/2addr p0, p1

    return p0
.end method

.method public computeVerticalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    .locals 6

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChild()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v4

    iget v5, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v0

    iget v5, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    iget v2, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v0, v5

    add-int/2addr v2, v0

    int-to-float v0, v2

    div-float/2addr v4, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    int-to-float v2, v3

    sub-float/2addr v2, v0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b()I

    move-result v0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->c()I

    move-result p0

    div-int/2addr p0, v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I

    move-result p1

    sub-int/2addr p1, p0

    if-gtz p1, :cond_1

    return v1

    :cond_1
    int-to-float p0, p1

    cmpl-float p1, v2, p0

    if-ltz p1, :cond_2

    const/16 p0, 0x3e8

    return p0

    :cond_2
    const/high16 p1, 0x447a0000    # 1000.0f

    mul-float/2addr v2, p1

    div-float/2addr v2, p0

    float-to-int p0, v2

    return p0
.end method

.method public computeVerticalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    .locals 0

    const/16 p0, 0x3e8

    return p0
.end method

.method public generateDefaultLayoutParams()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    .locals 2

    new-instance p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    return-object p0
.end method

.method public getFirstFullyVisibleChild()Landroid/view/View;
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getFirstFullyVisibleChildIndex()I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    iget v2, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v2

    if-lt v1, v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public getFirstFullyVisibleChildPosition()I
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChild()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method public getLastFocusedChildIndexIfVisible()I
    .locals 5

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->m:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    iget v4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->m:I

    if-ne v3, v4, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v2

    iget v3, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v3, v2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingBottom()I

    move-result p0

    sub-int/2addr v2, p0

    if-le v3, v2, :cond_1

    goto :goto_1

    :cond_1
    return v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method public getLastFullyVisibleChild()Landroid/view/View;
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getLastFullyVisibleChildIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLastFullyVisibleChildIndex()I
    .locals 4

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v1

    iget v2, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v2, v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v1, v3

    if-gt v2, v1, :cond_0

    return v0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public getLastFullyVisibleChildPosition()I
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getLastFullyVisibleChild()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method public getPageDownPosition()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    return p0
.end method

.method public getPageUpPosition()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    return p0
.end method

.method public isAtBottom()Z
    .locals 3

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getLastFullyVisibleChildIndex()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getItemCount()I

    move-result p0

    sub-int/2addr p0, v2

    if-eq v0, p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    return v2
.end method

.method public isAtTop()Z
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildIndex()I

    move-result p0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public offsetRows()V
    .locals 13

    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->c:Z

    if-nez v0, :cond_0

    goto/16 :goto_a

    :cond_0
    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->d:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "CarLayoutManager"

    if-ne v0, v6, :cond_7

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {v7, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_10

    const-string p0, ":: offsetRowsByPage anchorView null"

    :goto_0
    invoke-static {v7, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v1, v0

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v8, v0

    sub-int/2addr v8, v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v0

    sub-int/2addr v1, v0

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v0

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v0, v9

    invoke-static {v7, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    filled-new-array {v8, v1, v9}, [Ljava/lang/Object;

    move-result-object v1

    const-string v8, ":: offsetRowsByPage scrollDistance:%s, distanceLeft:%s, scrollPercentage:%s"

    invoke-static {v8, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-virtual {p0, v5}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    new-array v3, v3, [I

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->getLocationInWindow([I)V

    aget v3, v3, v6

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v3, v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v1

    move v6, v5

    :goto_1
    if-ge v6, v1, :cond_10

    invoke-virtual {p0, v6}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v8

    iget v9, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    if-ge v8, v9, :cond_3

    invoke-virtual {v7, v2}, Landroid/view/View;->setAlpha(F)V

    neg-int v8, v3

    :goto_2
    int-to-float v8, v8

    invoke-direct {p0, v7, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroid/view/View;F)V

    goto :goto_4

    :cond_3
    iget v9, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    if-ge v8, v9, :cond_6

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v9, v8, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    if-gez v9, :cond_4

    iget v9, v8, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    rsub-int/lit8 v9, v9, 0x0

    goto :goto_3

    :cond_4
    move v9, v5

    :goto_3
    iget v10, v8, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    if-gez v10, :cond_5

    iget v8, v8, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    sub-int/2addr v9, v8

    :cond_5
    add-int/2addr v9, v3

    int-to-float v8, v9

    iget-object v9, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a:Landroid/view/animation/AccelerateInterpolator;

    invoke-virtual {v9, v0}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result v9

    mul-float/2addr v8, v9

    float-to-int v8, v8

    invoke-virtual {v7, v4}, Landroid/view/View;->setAlpha(F)V

    neg-int v8, v8

    goto :goto_2

    :cond_6
    invoke-virtual {v7, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-direct {p0, v7, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroid/view/View;F)V

    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_7
    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    if-nez v0, :cond_8

    invoke-static {v7, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_10

    const-string p0, ":: offsetRowsIndividually getChildCount=0"

    goto/16 :goto_0

    :cond_8
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v6

    :goto_5
    if-ltz v0, :cond_a

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v8

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v1, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v8, v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v1

    if-gt v8, v1, :cond_9

    goto :goto_6

    :cond_9
    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    :cond_a
    const/4 v0, -0x1

    :goto_6
    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-static {v7, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v8, 0x39

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v8, ":: offsetRowsIndividually danglingChildIndex: "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    invoke-virtual {p0, v5}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    new-array v3, v3, [I

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->getLocationInWindow([I)V

    aget v3, v3, v6

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v3, v1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v1

    :goto_7
    if-ge v5, v1, :cond_10

    invoke-virtual {p0, v5}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget v8, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    if-gez v8, :cond_c

    iget v8, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int v8, v3, v8

    goto :goto_8

    :cond_c
    move v8, v3

    :goto_8
    iget v9, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    if-gez v9, :cond_d

    iget v9, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    sub-int/2addr v8, v9

    :cond_d
    if-ge v5, v0, :cond_e

    invoke-virtual {v6, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_9

    :cond_e
    if-le v5, v0, :cond_f

    invoke-virtual {v6, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-direct {p0, v6, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroid/view/View;F)V

    goto :goto_9

    :cond_f
    invoke-virtual {p0, v6}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v9

    iget v10, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    iget v11, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    invoke-virtual {p0, v6}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v12

    iget v7, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v7, v12

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v12

    sub-int/2addr v7, v12

    int-to-float v7, v7

    add-int/2addr v9, v10

    add-int/2addr v9, v11

    int-to-float v9, v9

    div-float/2addr v7, v9

    iget-object v9, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a:Landroid/view/animation/AccelerateInterpolator;

    sub-float v7, v4, v7

    invoke-virtual {v9, v7}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result v7

    invoke-virtual {v6, v4}, Landroid/view/View;->setAlpha(F)V

    int-to-float v8, v8

    mul-float/2addr v7, v8

    neg-float v7, v7

    invoke-direct {p0, v6, v7}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroid/view/View;F)V

    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_10
    :goto_a
    return-void
.end method

.method public onAddFocusables(Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList;II)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFocusedChild()Landroid/view/View;

    move-result-object p1

    const/4 p4, 0x0

    if-eqz p1, :cond_0

    return p4

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildIndex()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    const-string p0, "CarLayoutManager"

    const-string p1, "There is a focused child but no first fully visible child."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p4

    :cond_1
    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    if-lez v1, :cond_2

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    move p1, v1

    :cond_2
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p3, v1, :cond_4

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result p3

    if-ge p1, p3, :cond_3

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    if-ne p3, v2, :cond_6

    :goto_1
    if-ltz p1, :cond_5

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_5
    return v2

    :cond_6
    const/16 p1, 0x82

    if-ne p3, p1, :cond_7

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getLastFocusedChildIndexIfVisible()I

    move-result p1

    if-eq p1, v0, :cond_7

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return v2

    :cond_7
    return p4
.end method

.method public onAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->offsetRows()V

    return-void
.end method

.method public onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V

    return-void
.end method

.method public onFocusSearchFailed(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onItemsChanged(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onItemsChanged(Landroidx/recyclerview/widget/RecyclerView;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->n:I

    return-void
.end method

.method public onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    iget v1, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->r:I

    const/4 v8, 0x0

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChild()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    move/from16 v17, v3

    move v3, v1

    move/from16 v1, v17

    goto :goto_0

    :cond_0
    move v3, v2

    move v1, v8

    goto :goto_0

    :cond_1
    iput v2, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->r:I

    iput v1, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    iput v2, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    iput v2, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    move v3, v2

    :goto_0
    const-string v9, "CarLayoutManager"

    const/4 v10, 0x2

    invoke-static {v9, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v4, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->r:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v4, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget v4, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget v4, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    filled-new-array/range {v11 .. v16}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, ":: onLayoutChildren anchorPosition:%s, anchorTop:%s, mPendingScrollPosition: %s, mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-virtual/range {p0 .. p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->detachAndScrapAttachedViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getItemCount()I

    move-result v4

    const/4 v11, 0x1

    sub-int/2addr v4, v11

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ltz v12, :cond_5

    invoke-virtual {v6, v12}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {v0, v1, v8, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingLeft()I

    move-result v5

    iget v13, v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I

    add-int/2addr v5, v13

    if-ne v3, v2, :cond_3

    iget v3, v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    :cond_3
    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v2

    add-int v4, v5, v2

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v2

    add-int/2addr v2, v3

    move/from16 v17, v5

    move v5, v2

    move/from16 v2, v17

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    invoke-virtual {v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->addView(Landroid/view/View;)V

    move-object v2, v1

    :goto_1
    invoke-direct {v0, v7, v2, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-direct {v0, v6, v2, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    goto :goto_1

    :cond_4
    :goto_2
    invoke-direct {v0, v7, v1, v11}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;I)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-direct {v0, v6, v1, v11}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    goto :goto_2

    :cond_5
    invoke-direct {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a()V

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->offsetRows()V

    invoke-static {v9, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v1

    if-le v1, v11, :cond_6

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v1

    invoke-virtual {v0, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v2

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v11

    invoke-virtual {v0, v3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0x51

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v5, "Currently showing "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " views "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " anchor "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getLastFullyVisibleChildIndex()I

    move-result v1

    add-int/2addr v1, v11

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildIndex()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->o:I

    invoke-virtual {v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildPosition()I

    move-result v1

    iget v2, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->o:I

    div-int/2addr v1, v2

    iput v1, v0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->p:I

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "viewsPerPage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRequestChildFocus(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;Landroid/view/View;)Z
    .locals 7

    const-string p2, "CarLayoutManager"

    const/4 v0, 0x1

    if-nez p3, :cond_0

    const-string p0, "onRequestChildFocus with a null child!"

    invoke-static {p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x2

    invoke-static {p2, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, ":: onRequestChildFocus child: %s, focused: %s"

    filled-new-array {p3, p4}, [Ljava/lang/Object;

    move-result-object p4

    invoke-static {v1, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p0, p3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result p4

    iget v1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->m:I

    if-eq p4, v1, :cond_6

    iput p4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->m:I

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->c()I

    move-result p4

    invoke-virtual {p0, p3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    invoke-virtual {p0, p3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->indexOfChild(Landroid/view/View;)I

    move-result p3

    :goto_0
    if-ltz p3, :cond_6

    invoke-virtual {p0, p3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v4, 0x22

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v4, "Child is null at index "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_2
    if-nez p3, :cond_4

    :cond_3
    :goto_1
    invoke-virtual {p0, v3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return v0

    :cond_4
    add-int/lit8 v4, p3, -0x1

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v5

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v4

    sub-int v5, v1, v5

    div-int/lit8 v6, p4, 0x2

    if-gt v5, v6, :cond_3

    sub-int v4, v2, v4

    if-le v4, p4, :cond_5

    goto :goto_1

    :cond_5
    :goto_2
    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    :cond_6
    :goto_3
    return v0
.end method

.method public onScrollStateChanged(I)V
    .locals 5

    const-string v0, "CarLayoutManager"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x23

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, ":: onScrollStateChanged "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v3

    if-gt v2, v3, :cond_3

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->requestLayout()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    :cond_3
    :goto_0
    if-eq p1, v1, :cond_4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    :cond_4
    iput p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->e:I

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a()V

    return-void
.end method

.method public scrollToPosition(I)V
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->r:I

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->requestLayout()V

    return-void
.end method

.method public scrollVerticallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    .locals 12

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getItemCount()I

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_15

    if-nez p1, :cond_1

    goto/16 :goto_b

    :cond_1
    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    return v1

    :cond_2
    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    iget v4, v4, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v0, v4

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getLastFullyVisibleChildIndex()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_3

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    return v1

    :cond_3
    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v4

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getItemCount()I

    move-result v5

    sub-int/2addr v5, v2

    if-ne v4, v5, :cond_4

    move v4, v2

    goto :goto_0

    :cond_4
    move v4, v1

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChild()Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_5

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    return v1

    :cond_5
    invoke-virtual {p0, v5}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v6

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p0, v5}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v5

    iget v7, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v5, v7

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v7

    sub-int/2addr v5, v7

    if-eqz v4, :cond_6

    iget v4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    if-ne v6, v4, :cond_6

    if-le p1, v5, :cond_6

    if-lez p1, :cond_6

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    move p1, v5

    goto :goto_1

    :cond_6
    if-gez p1, :cond_7

    if-nez v3, :cond_7

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v4

    if-le v3, v4, :cond_7

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result p1

    sub-int p1, v0, p1

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    goto :goto_1

    :cond_7
    iput-boolean v1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    :goto_1
    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->e:I

    if-ne v0, v2, :cond_8

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    :cond_8
    neg-int v0, p1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->offsetChildrenVertical(I)V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    if-gez v3, :cond_9

    invoke-virtual {v0, v1}, Landroid/view/View;->setTop(I)V

    :cond_9
    if-lez p1, :cond_d

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFocusedChild()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v4

    goto :goto_2

    :cond_a
    const v4, 0x7fffffff

    :goto_2
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v5

    move v6, v1

    move v7, v6

    :goto_3
    if-ge v6, v5, :cond_b

    invoke-virtual {p0, v6}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v9

    invoke-virtual {p0, v8}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v8

    sub-int v10, v0, v3

    if-ge v9, v10, :cond_b

    add-int/lit8 v9, v4, -0x1

    if-ge v8, v9, :cond_b

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_b
    :goto_4
    sub-int/2addr v7, v2

    if-ltz v7, :cond_c

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V

    goto :goto_4

    :cond_c
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    :goto_5
    invoke-direct {p0, p3, v0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-direct {p0, p2, v0, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    goto :goto_5

    :cond_d
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFocusedChild()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-virtual {p0, v3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    goto :goto_6

    :cond_e
    const v3, -0x7fffffff

    :goto_6
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v2

    move v5, v1

    move v6, v5

    :goto_7
    if-ltz v4, :cond_f

    invoke-virtual {p0, v4}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v8

    invoke-virtual {p0, v7}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v7

    if-le v8, v0, :cond_f

    add-int/lit8 v8, v3, -0x1

    if-le v7, v8, :cond_f

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v4, -0x1

    move v11, v6

    move v6, v4

    move v4, v11

    goto :goto_7

    :cond_f
    :goto_8
    sub-int/2addr v5, v2

    if-ltz v5, :cond_10

    invoke-virtual {p0, v6}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V

    goto :goto_8

    :cond_10
    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    :goto_9
    invoke-direct {p0, p3, v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-direct {p0, p2, v0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    goto :goto_9

    :cond_11
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->offsetRows()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result p2

    if-le p2, v2, :cond_12

    const/4 p2, 0x2

    const-string p3, "CarLayoutManager"

    invoke-static {p3, p2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p2, v0, v1}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Currently showing  %d views (%d to %d)"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildPosition()I

    move-result p2

    iget p3, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->o:I

    div-int/2addr p2, p3

    iget-object p3, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->g:Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;

    if-eqz p3, :cond_14

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->p:I

    if-le p2, v0, :cond_13

    invoke-virtual {p3}, Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;->onPageDown()V

    goto :goto_a

    :cond_13
    if-ge p2, v0, :cond_14

    invoke-virtual {p3}, Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;->onPageUp()V

    :cond_14
    :goto_a
    iput p2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->p:I

    return p1

    :cond_15
    :goto_b
    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    return v1
.end method

.method public setOffsetRows(Z)V
    .locals 3

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->c:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->q:Landroid/util/LruCache;

    if-nez p1, :cond_0

    new-instance p1, Landroid/util/LruCache;

    const/16 v0, 0x1e

    invoke-direct {p1, v0}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->q:Landroid/util/LruCache;

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->offsetRows()V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_2

    invoke-virtual {p0, v0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->a(Landroid/view/View;F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->q:Landroid/util/LruCache;

    return-void
.end method

.method public setOnScrollListener(Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->g:Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;

    return-void
.end method

.method public setRowOffsetMode(I)V
    .locals 1

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->d:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->d:I

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->offsetRows()V

    return-void
.end method

.method public settleScrollForFling(Landroidx/recyclerview/widget/RecyclerView;I)Z
    .locals 7

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-boolean v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->i:Z

    if-nez v0, :cond_b

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ltz v0, :cond_a

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gez v0, :cond_1

    goto/16 :goto_5

    :cond_1
    if-gtz p2, :cond_3

    if-nez p2, :cond_2

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    if-ltz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v3

    :goto_1
    if-ltz p2, :cond_5

    if-nez p2, :cond_4

    iget v4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    if-gez v4, :cond_4

    goto :goto_2

    :cond_4
    move v4, v1

    goto :goto_3

    :cond_5
    :goto_2
    move v4, v3

    :goto_3
    if-eqz v0, :cond_7

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    if-eq v0, v2, :cond_7

    iget p2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->j:I

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->g:Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;->onGestureDown()V

    :cond_6
    return v3

    :cond_7
    if-eqz v4, :cond_9

    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    if-eq v0, v2, :cond_9

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->g:Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/PagedListView$OnScrollListener;->onGestureUp()V

    :cond_8
    return v3

    :cond_9
    iget v0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->h:I

    iget v2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->k:I

    iget v4, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->l:I

    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v6, 0x9d

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v6, "Error setting scroll for fling! flingVelocity: \t"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\tlastDragDistance: "

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\tpageUpAtStartOfDrag: "

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\tpageDownAtStartOfDrag: "

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "CarLayoutManager"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;->getTargetPosition()I

    move-result p0

    :goto_4
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return v3

    :cond_a
    :goto_5
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getFirstFullyVisibleChildIndex()I

    move-result p2

    if-eq p2, v2, :cond_b

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->getPosition(Landroid/view/View;)I

    move-result p0

    goto :goto_4

    :cond_b
    :goto_6
    return v1
.end method

.method public smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
    .locals 0

    new-instance p1, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    iget-object p2, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->b:Landroid/content/Context;

    invoke-direct {p1, p0, p2, p3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;-><init>(Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    invoke-virtual {p1, p3}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;->setTargetPosition(I)V

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->f:Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager$a;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/ui/CarLayoutManager;->startSmoothScroll(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V

    return-void
.end method
