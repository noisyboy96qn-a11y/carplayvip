.class public final enum Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;
.super Ljava/lang/Enum;
.source "VoiceCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/core/VoiceCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum BACK:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum FULLSCREEN:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum OPEN_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum PAUSE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum PLAY:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum SEEK_ABSOLUTE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

.field public static final enum SEEK_RELATIVE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;


# direct methods
.method private static synthetic $values()[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;
    .locals 9

    .line 4
    sget-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v2, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v3, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PLAY:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v4, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PAUSE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v5, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_RELATIVE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v6, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_ABSOLUTE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v7, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->BACK:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    sget-object v8, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->FULLSCREEN:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    filled-new-array/range {v0 .. v8}, [Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "OPEN_YOUTUBE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "OPEN_WEB"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "SEARCH_YOUTUBE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "PLAY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PLAY:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "PAUSE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PAUSE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "SEEK_RELATIVE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_RELATIVE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "SEEK_ABSOLUTE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_ABSOLUTE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "BACK"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->BACK:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "FULLSCREEN"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->FULLSCREEN:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->$values()[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    move-result-object v0

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->$VALUES:[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 4
    const-class v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    return-object p0
.end method

.method public static values()[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;
    .locals 1

    .line 4
    sget-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->$VALUES:[Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-virtual {v0}, [Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    return-object v0
.end method
