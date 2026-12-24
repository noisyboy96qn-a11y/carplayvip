.class public final synthetic Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

.field public final synthetic f$1:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/media/PlaybackService;Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;->f$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;->f$1:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;->f$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;->f$1:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    check-cast p1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    invoke-static {v0, v1, p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->$r8$lambda$0dO2fGrkvc5UTlhjOktGFRlZO6o(Lcom/otonoj1301/ytcar/media/PlaybackService;Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V

    return-void
.end method
