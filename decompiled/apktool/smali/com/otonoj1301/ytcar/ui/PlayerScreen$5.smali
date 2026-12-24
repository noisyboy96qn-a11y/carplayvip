.class synthetic Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;
.super Ljava/lang/Object;
.source "PlayerScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 630
    invoke-static {}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->values()[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    :try_start_0
    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PLAY:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PAUSE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_RELATIVE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_ABSOLUTE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->BACK:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->FULLSCREEN:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    return-void
.end method
