.class public final Lcom/otonoj1301/ytcar/voice/VoiceController;
.super Ljava/lang/Object;
.source "VoiceController.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# static fields
.field private static final PARTIAL_COMMIT_DELAY_MS:J = 0x5dcL

.field private static final SILENCE_TIMEOUT_MS:J = 0x2ee0L


# instance fields
.field private final command:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/otonoj1301/ytcar/core/VoiceCommand;",
            ">;"
        }
    .end annotation
.end field

.field private final commitPartial:Ljava/lang/Runnable;

.field private final cues:Lcom/otonoj1301/ytcar/voice/VoiceCue;

.field private destroyed:Z

.field private final host:Lcom/otonoj1301/ytcar/ui/UiHost;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private partialText:Ljava/lang/String;

.field private readyCuePlayed:Z

.field private recognizer:Landroid/speech/SpeechRecognizer;

.field private final silenceTimeout:Ljava/lang/Runnable;

.field private final status:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$kdc0vT4wQVlfwVcfLlcQZluv7SM(Lcom/otonoj1301/ytcar/voice/VoiceController;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->onSilenceTimeout()V

    return-void
.end method

.method public static synthetic $r8$lambda$uukMsS5l2rkuVvFVSU3fzFH4hOA(Lcom/otonoj1301/ytcar/voice/VoiceController;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$vsQbha51GRg-cTq3tMh11iVyhoQ(Lcom/otonoj1301/ytcar/voice/VoiceController;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->commitPartial()V

    return-void
.end method

.method public constructor <init>(Lcom/otonoj1301/ytcar/ui/UiHost;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/otonoj1301/ytcar/ui/UiHost;",
            "Ljava/util/function/Consumer<",
            "Lcom/otonoj1301/ytcar/core/VoiceCommand;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 42
    new-instance v0, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/voice/VoiceCuePlayer;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/otonoj1301/ytcar/voice/VoiceController;-><init>(Lcom/otonoj1301/ytcar/ui/UiHost;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Lcom/otonoj1301/ytcar/voice/VoiceCue;)V

    return-void
.end method

.method constructor <init>(Lcom/otonoj1301/ytcar/ui/UiHost;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Lcom/otonoj1301/ytcar/voice/VoiceCue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/otonoj1301/ytcar/ui/UiHost;",
            "Ljava/util/function/Consumer<",
            "Lcom/otonoj1301/ytcar/core/VoiceCommand;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/otonoj1301/ytcar/voice/VoiceCue;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    .line 27
    new-instance v0, Lcom/otonoj1301/ytcar/voice/VoiceController$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/voice/VoiceController$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/voice/VoiceController;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->commitPartial:Ljava/lang/Runnable;

    .line 28
    new-instance v0, Lcom/otonoj1301/ytcar/voice/VoiceController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/voice/VoiceController$$ExternalSyntheticLambda1;-><init>(Lcom/otonoj1301/ytcar/voice/VoiceController;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->command:Ljava/util/function/Consumer;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    iput-object p4, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->cues:Lcom/otonoj1301/ytcar/voice/VoiceCue;

    return-void
.end method

.method private accept(Ljava/lang/String;)V
    .locals 3

    .line 197
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0110\u00e3 nghe: \u201c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u201d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 198
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->command:Ljava/util/function/Consumer;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->parse(Ljava/lang/String;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private armSilenceTimeout()V
    .locals 3

    .line 107
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 108
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2ee0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private clearPartial()V
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->commitPartial:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 203
    const-string v0, ""

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    return-void
.end method

.method private commitPartial()V
    .locals 2

    .line 178
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    const/4 v1, 0x0

    .line 180
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 181
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 182
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->clearPartial()V

    .line 183
    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 184
    :cond_1
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->accept(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private finishCue()V
    .locals 1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->releaseCarMicAfterVoice(Landroid/content/Context;)V

    .line 36
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->readyCuePlayed:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->readyCuePlayed:Z

    .line 38
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->cues:Lcom/otonoj1301/ytcar/voice/VoiceCue;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/voice/VoiceCue;->finish()V

    return-void
.end method

.method private synthetic lambda$start$0()V
    .locals 4

    .line 53
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 55
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    const-string v0, "Thi\u1ebft b\u1ecb ch\u01b0a c\u00f3 d\u1ecbch v\u1ee5 nh\u1eadn gi\u1ecdng n\u00f3i."

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 57
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_2

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    .line 60
    invoke-virtual {v0, p0}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    .line 63
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->voice_start_failed:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 67
    :cond_2
    :goto_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    .line 68
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.speech.extra.LANGUAGE"

    const-string v2, "vi-VN"

    .line 69
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.speech.extra.MAX_RESULTS"

    const/4 v2, 0x3

    .line 70
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.speech.extra.PARTIAL_RESULTS"

    const/4 v2, 0x1

    .line 71
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    .line 72
    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v1

    sget v3, Lcom/otonoj1301/ytcar/R$string;->voice_hint:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.speech.extra.PROMPT"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 73
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 74
    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v2}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/otonoj1301/ytcar/R$string;->listening:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 76
    :try_start_1
    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v2}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v2

    invoke-static {v1, v2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->prepareCarMicForVoice(Landroid/content/Context;Z)V

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v1, v0}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 77
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->armSilenceTimeout()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 80
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 81
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 82
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->releaseRecognizer()V

    .line 83
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->voice_start_failed:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private onSilenceTimeout()V
    .locals 2

    .line 188
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroyed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 189
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 190
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 191
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->clearPartial()V

    .line 192
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 193
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->voice_silence_timeout:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private releaseRecognizer()V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V

    :cond_0
    const/4 v0, 0x0

    .line 112
    iput-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 90
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 91
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 92
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->clearPartial()V

    .line 93
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/speech/SpeechRecognizer;->cancel()V

    :cond_0
    return-void
.end method

.method public destroy()V
    .locals 1

    const/4 v0, 0x1

    .line 115
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroyed:Z

    .line 116
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->cancel()V

    .line 117
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->releaseRecognizer()V

    .line 118
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->cues:Lcom/otonoj1301/ytcar/voice/VoiceCue;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/voice/VoiceCue;->release()V

    return-void
.end method

.method public isListening()Z
    .locals 0

    .line 95
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    return p0
.end method

.method public onBeginningOfSpeech()V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    return-void
.end method

.method public onEndOfSpeech()V
    .locals 2

    .line 130
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroyed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 132
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 133
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    const-string v0, "\u0110ang nh\u1eadn l\u1ec7nh\u2026"

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onError(I)V
    .locals 2

    .line 136
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 137
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 138
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 139
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 140
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->clearPartial()V

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/16 v0, 0xb

    if-ne p1, v0, :cond_2

    .line 142
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->releaseRecognizer()V

    .line 143
    :cond_2
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    packed-switch p1, :pswitch_data_0

    .line 150
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Kh\u00f4ng nh\u1eadn \u0111\u01b0\u1ee3c gi\u1ecdng n\u00f3i. H\u00e3y th\u1eed l\u1ea1i ("

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 144
    :pswitch_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/otonoj1301/ytcar/R$string;->mic_permission:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 147
    :pswitch_2
    const-string p0, "Micro \u0111ang b\u1eadn. H\u00e3y th\u1eed l\u1ea1i."

    goto :goto_0

    .line 145
    :pswitch_3
    const-string p0, "Ch\u01b0a nghe r\u00f5. Ch\u1ea1m micro v\u00e0 n\u00f3i l\u1ea1i."

    goto :goto_0

    .line 149
    :pswitch_4
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/otonoj1301/ytcar/R$string;->voice_start_failed:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 146
    :pswitch_5
    const-string p0, "Ki\u1ec3m tra m\u1ea1ng r\u1ed3i th\u1eed nh\u1eadn gi\u1ecdng n\u00f3i l\u1ea1i."

    .line 143
    :goto_0
    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 3

    .line 164
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 166
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 167
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 168
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 169
    :cond_2
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 170
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 171
    :cond_3
    iput-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    .line 172
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0110ang nghe: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 173
    iget-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->commitPartial:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 174
    iget-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->commitPartial:Ljava/lang/Runnable;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_0
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 1

    .line 121
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroyed:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->readyCuePlayed:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 122
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->readyCuePlayed:Z

    .line 123
    iget-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->cues:Lcom/otonoj1301/ytcar/voice/VoiceCue;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/voice/VoiceCue;->start()V

    .line 124
    iget-object p1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->status:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/otonoj1301/ytcar/R$string;->listening:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 2

    .line 154
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-nez v0, :cond_0

    return-void

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->silenceTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 156
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 157
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    .line 159
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->finishCue()V

    .line 160
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->clearPartial()V

    .line 161
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/voice/VoiceController;->accept(Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    const/4 p1, 0x7

    .line 157
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/voice/VoiceController;->onError(I)V

    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0

    invoke-static {p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->onVoiceRmsChanged(F)V

    return-void
.end method

.method public partialText()Ljava/lang/String;
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    return-object p0
.end method

.method public start()V
    .locals 2

    .line 50
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroyed:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->clearPartial()V

    .line 52
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    new-instance v1, Lcom/otonoj1301/ytcar/voice/VoiceController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/voice/VoiceController$$ExternalSyntheticLambda2;-><init>(Lcom/otonoj1301/ytcar/voice/VoiceController;)V

    invoke-interface {v0, v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->requestVoicePermission(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public submitPartialOrCancel()Z
    .locals 2

    .line 98
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->listening:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText:Ljava/lang/String;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 100
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->cancel()V

    return v1

    .line 103
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->commitPartial()V

    const/4 p0, 0x1

    return p0
.end method
