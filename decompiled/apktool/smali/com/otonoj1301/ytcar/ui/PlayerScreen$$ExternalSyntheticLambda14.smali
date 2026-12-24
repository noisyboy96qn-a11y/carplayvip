.class public final synthetic Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field public final synthetic f$1:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$1:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$3:Ljava/lang/String;

    iput-wide p5, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$4:J

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$1:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$3:Ljava/lang/String;

    iget-wide v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;->f$4:J

    move-object v6, p1

    check-cast v6, Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->$r8$lambda$o4LqbiDwhAzm3LvLsCEGbGM0FqU(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method
