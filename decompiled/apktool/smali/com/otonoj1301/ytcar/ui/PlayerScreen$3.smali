.class Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;
.super Ljava/lang/Object;
.source "PlayerScreen.java"

# interfaces
.implements Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;->configureGestureMappings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 482
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finish(Z)V
    .locals 2

    .line 504
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetroot(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$id;->scrub_preview:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-nez p1, :cond_0

    .line 505
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubPageToken(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubPageToken(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 506
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p1

    iget-boolean p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 507
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubTarget(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seek(J)V

    .line 508
    :cond_0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    return-void
.end method

.method public move(F)V
    .locals 9

    .line 495
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubStart(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide v3

    float-to-double v5, p1

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide v7

    long-to-double v7, v7

    mul-double/2addr v5, v7

    .line 496
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    add-long/2addr v3, v5

    .line 495
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubTarget(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V

    .line 497
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetroot(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/otonoj1301/ytcar/R$id;->scrub_preview:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubTarget(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide v1

    div-long/2addr v1, v3

    .line 499
    invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 498
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    .line 500
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 501
    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    return-void
.end method

.method public start(I)Z
    .locals 3

    .line 484
    sget-object v0, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->GESTURES:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/4 p1, 0x5

    .line 485
    :goto_0
    aget-object p1, v0, p1

    .line 486
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;

    move-result-object v0

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->action(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "scrub"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p1

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 487
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p1

    iget-boolean p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 488
    :cond_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubTarget(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V

    invoke-static {p1, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubStart(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V

    .line 489
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V

    .line 490
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 491
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputscrubPageToken(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V

    .line 492
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J

    move-result-wide p0

    const-wide/16 v1, 0x0

    cmp-long p0, p0, v1

    if-lez p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_1
    return v0
.end method
