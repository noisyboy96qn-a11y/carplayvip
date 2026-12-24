.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;->f$0:Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;->f$0:Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;->f$1:Landroid/widget/LinearLayout;

    invoke-static {v0, p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$4(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
