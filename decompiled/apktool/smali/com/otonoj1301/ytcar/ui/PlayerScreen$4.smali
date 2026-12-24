.class Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;
.super Landroid/widget/BaseAdapter;
.source "PlayerScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field final synthetic val$entries:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/util/List;)V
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

    .line 987
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->val$entries:Ljava/util/List;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 988
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->val$entries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;
    .locals 0

    .line 989
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->val$entries:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    return-object p0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 987
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->getItem(I)Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 993
    :cond_0
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;

    move-result-object p2

    .line 992
    invoke-interface {p2}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/otonoj1301/ytcar/R$layout;->site_launcher_item:I

    const/4 v1, 0x0

    .line 993
    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 994
    :goto_0
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->getItem(I)Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    move-result-object p1

    .line 995
    sget p3, Lcom/otonoj1301/ytcar/R$id;->site_icon:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 996
    const-string v0, "https://m.youtube.com/"

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    .line 997
    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    if-eqz v0, :cond_1

    .line 998
    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->ic_youtube:I

    goto :goto_1

    :cond_1
    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->ic_bookmark_site:I

    :goto_1
    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    if-nez v0, :cond_2

    .line 999
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetbookmarkFavicons(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    move-result-object p0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p3}, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;->load(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 1000
    :cond_2
    sget p0, Lcom/otonoj1301/ytcar/R$id;->site_title:I

    invoke-virtual {p2, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1001
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object p2
.end method
