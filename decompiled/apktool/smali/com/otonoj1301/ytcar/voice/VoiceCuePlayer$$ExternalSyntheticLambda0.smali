.class public final synthetic Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;

.field public final synthetic f$1:Landroid/media/AudioTrack;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;Landroid/media/AudioTrack;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;->f$0:Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;->f$1:Landroid/media/AudioTrack;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;->f$0:Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer$$ExternalSyntheticLambda0;->f$1:Landroid/media/AudioTrack;

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;->$r8$lambda$DuUUcA83e5wIC9eGijt8H1qDPt8(Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;Landroid/media/AudioTrack;)V

    return-void
.end method
