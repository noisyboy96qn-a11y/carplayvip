.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/MainActivity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;->f$2:Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    return-void
.end method


# virtual methods
.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;->f$1:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;->f$2:Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->$r8$lambda$hlAeapQ3DZOgGMksSTWK7GuObfA(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result p0

    return p0
.end method
