.class public final Lcom/otonoj1301/ytcar/core/VoiceCommandParser;
.super Ljava/lang/Object;
.source "VoiceCommandParser.java"


# static fields
.field private static final NUMBER_WORD:Ljava/lang/String; = "(?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le)"

.field private static final QUANTITY:Ljava/util/regex/Pattern;

.field private static final SPOKEN_TIME:Ljava/util/regex/Pattern;

.field private static final TIME:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    const-string v0, "(\\d+)\\s*(gio|hour|phut|minute|giay|second)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->TIME:Ljava/util/regex/Pattern;

    .line 11
    const-string v0, "((?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le)(?:\\s+(?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le))*)\\s*(gio|phut|giay|hours?|minutes?|seconds?)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->SPOKEN_TIME:Ljava/util/regex/Pattern;

    .line 12
    const-string v0, "\\b(?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->QUANTITY:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static afterWords(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    .line 51
    const-string v0, "\\S+\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, p1, :cond_0

    .line 53
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static duration(Ljava/lang/String;)J
    .locals 22

    .line 59
    sget-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->SPOKEN_TIME:Ljava/util/regex/Pattern;

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 60
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const-string v6, "minute"

    const-string v9, "phut"

    const-string v10, "hour"

    const-wide/16 v11, 0xe10

    const-string v13, "gio"

    const/4 v14, 0x2

    const/4 v15, 0x1

    const-wide/32 v4, 0x15180

    if-eqz v3, :cond_4

    .line 61
    invoke-virtual {v0, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->spokenNumber(Ljava/lang/String;)J

    move-result-wide v18

    .line 62
    invoke-virtual {v0, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 63
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_3

    invoke-virtual {v3, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    goto :goto_2

    .line 64
    :cond_0
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const-wide/16 v16, 0x1

    goto :goto_3

    :cond_2
    :goto_1
    const-wide/16 v16, 0x3c

    goto :goto_3

    :cond_3
    :goto_2
    move-wide/from16 v16, v11

    :goto_3
    mul-long v18, v18, v16

    add-long v1, v1, v18

    .line 65
    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    goto :goto_0

    .line 67
    :cond_4
    sget-object v3, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->TIME:Ljava/util/regex/Pattern;

    const-string v7, " "

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 68
    :goto_4
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 70
    :try_start_0
    invoke-virtual {v0, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-wide v7, v4

    .line 72
    :goto_5
    invoke-virtual {v0, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 73
    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_8

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_5

    goto :goto_7

    .line 74
    :cond_5
    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_7

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_6

    :cond_6
    const-wide/16 v20, 0x1

    goto :goto_8

    :cond_7
    :goto_6
    const-wide/16 v20, 0x3c

    goto :goto_8

    :cond_8
    :goto_7
    move-wide/from16 v20, v11

    :goto_8
    mul-long v7, v7, v20

    add-long/2addr v1, v7

    .line 75
    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    goto :goto_4

    :cond_9
    return-wide v1
.end method

.method static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 110
    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\p{M}"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x111

    const/16 v1, 0x64

    .line 111
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x110

    const/16 v1, 0x44

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 112
    const-string v0, "[,.!?]"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/otonoj1301/ytcar/core/VoiceCommand;
    .locals 9

    .line 16
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 17
    :goto_0
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 18
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11

    const-string v2, "(?:mo |bat )?(?:youtube|you tube|ytcar|yt car|ung dung)(?: len)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 20
    :cond_1
    const-string v2, "(?:tam dung|dung|dung lai|pause)(?: video| nhac)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 21
    sget-object p0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PAUSE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->of(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p0

    return-object p0

    .line 22
    :cond_2
    const-string v2, "(?:phat|phat tiep|tiep tuc|play|resume)(?: video| nhac)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 23
    sget-object p0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->PLAY:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->of(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p0

    return-object p0

    .line 24
    :cond_3
    const-string v2, "(?:quay lai|tro lai|back)"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object p0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->BACK:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->of(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p0

    return-object p0

    .line 25
    :cond_4
    const-string v2, "(?:toan man hinh|full screen|fullscreen)"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object p0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->FULLSCREEN:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->of(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p0

    return-object p0

    .line 26
    :cond_5
    const-string v2, "(?:mo |bat )?instagram(?: reels?)?(?: len)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_6

    .line 27
    new-instance p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    sget-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "https://www.instagram.com/reels/"

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object p0

    .line 28
    :cond_6
    const-string v2, "(?:mo )?(?:web|trinh duyet)"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 29
    new-instance p0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    sget-object v0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const-string v1, "https://www.google.com/"

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object p0

    .line 30
    :cond_7
    const-string v2, "mo web "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "mo trang "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto/16 :goto_2

    .line 32
    :cond_8
    const-string v2, "^(?:tua|lui|seek|rewind|tien)\\b.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_e

    .line 33
    invoke-static {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->duration(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long p0, v7, v3

    if-nez p0, :cond_9

    .line 34
    sget-object p0, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->QUANTITY:Ljava/util/regex/Pattern;

    invoke-virtual {p0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-nez p0, :cond_9

    const-wide/16 v7, 0xa

    .line 35
    :cond_9
    const-string p0, ".*\\b(?:toi|den|to)\\b.*"

    invoke-virtual {v1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    .line 36
    const-string v2, "lui"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "rewind"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "tua lui"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_a
    move v5, v6

    .line 37
    :cond_b
    new-instance v1, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    if-eqz p0, :cond_c

    sget-object v2, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_ABSOLUTE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    goto :goto_1

    :cond_c
    sget-object v2, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEEK_RELATIVE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    :goto_1
    const-wide/16 v3, 0x3e8

    mul-long/2addr v7, v3

    if-eqz v5, :cond_d

    if-nez p0, :cond_d

    const/4 v6, -0x1

    :cond_d
    int-to-long v3, v6

    mul-long/2addr v7, v3

    .line 38
    invoke-direct {v1, v2, v0, v7, v8}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object v1

    .line 40
    :cond_e
    const-string v0, "^(?:tim|tim kiem|phat|mo youtube|youtube|search)(?: tren youtube)?\\s+(.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 41
    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 43
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->start(I)I

    move-result v0

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    .line 44
    invoke-static {p0, v0}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->afterWords(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 45
    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-direct {v0, v1, p0, v3, v4}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object v0

    .line 47
    :cond_f
    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-direct {v0, v1, p0, v3, v4}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object v0

    .line 31
    :cond_10
    :goto_2
    new-instance v0, Lcom/otonoj1301/ytcar/core/VoiceCommand;

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_WEB:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->afterWords(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0, v3, v4}, Lcom/otonoj1301/ytcar/core/VoiceCommand;-><init>(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;Ljava/lang/String;J)V

    return-object v0

    .line 19
    :cond_11
    :goto_3
    sget-object p0, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->of(Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p0

    return-object p0
.end method

.method private static spokenNumber(Ljava/lang/String;)J
    .locals 16

    .line 82
    const-string v0, "\\s+"

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v4, 0x0

    move v5, v4

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    :goto_0
    const-wide/32 v12, 0x15180

    if-ge v5, v1, :cond_11

    aget-object v14, v0, v5

    .line 83
    const-string v15, "linh"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_10

    const-string v15, "le"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_0

    goto/16 :goto_5

    .line 84
    :cond_0
    const-string v15, "muoi"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    const-wide/16 v2, 0x1

    if-eqz v15, :cond_1

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v10, 0xa

    :goto_1
    mul-long/2addr v2, v10

    add-long/2addr v8, v2

    :goto_2
    :pswitch_0
    const-wide/16 v10, 0x0

    goto/16 :goto_5

    .line 85
    :cond_1
    const-string v15, "tram"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v10, 0x64

    goto :goto_1

    .line 86
    :cond_2
    const-string v15, "nghin"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    add-long/2addr v8, v10

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v8, 0x3e8

    mul-long/2addr v2, v8

    add-long/2addr v6, v2

    const-wide/16 v8, 0x0

    goto :goto_2

    .line 88
    :cond_3
    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    move-result v10

    const/4 v11, -0x1

    sparse-switch v10, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string v10, "khong"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    goto/16 :goto_3

    :cond_4
    const/16 v11, 0xb

    goto/16 :goto_3

    :sswitch_1
    const-string v10, "chin"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    goto/16 :goto_3

    :cond_5
    const/16 v11, 0xa

    goto/16 :goto_3

    :sswitch_2
    const-string v10, "tam"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    goto/16 :goto_3

    :cond_6
    const/16 v11, 0x9

    goto/16 :goto_3

    :sswitch_3
    const-string v10, "sau"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    goto/16 :goto_3

    :cond_7
    const/16 v11, 0x8

    goto/16 :goto_3

    :sswitch_4
    const-string v10, "nam"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_3

    :cond_8
    const/4 v11, 0x7

    goto :goto_3

    :sswitch_5
    const-string v10, "mot"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    goto :goto_3

    :cond_9
    const/4 v11, 0x6

    goto :goto_3

    :sswitch_6
    const-string v10, "lam"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_3

    :cond_a
    const/4 v11, 0x5

    goto :goto_3

    :sswitch_7
    const-string v10, "hai"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    goto :goto_3

    :cond_b
    const/4 v11, 0x4

    goto :goto_3

    :sswitch_8
    const-string v10, "bon"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    goto :goto_3

    :cond_c
    const/4 v11, 0x3

    goto :goto_3

    :sswitch_9
    const-string v10, "bay"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d

    goto :goto_3

    :cond_d
    const/4 v11, 0x2

    goto :goto_3

    :sswitch_a
    const-string v10, "tu"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    goto :goto_3

    :cond_e
    const/4 v11, 0x1

    goto :goto_3

    :sswitch_b
    const-string v10, "ba"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    goto :goto_3

    :cond_f
    move v11, v4

    :goto_3
    packed-switch v11, :pswitch_data_0

    .line 100
    :try_start_0
    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-wide v10, v12

    goto :goto_5

    :pswitch_1
    const-wide/16 v2, 0x9

    goto :goto_4

    :pswitch_2
    const-wide/16 v2, 0x8

    goto :goto_4

    :pswitch_3
    const-wide/16 v2, 0x6

    :goto_4
    :pswitch_4
    move-wide v10, v2

    goto :goto_5

    :pswitch_5
    const-wide/16 v2, 0x5

    goto :goto_4

    :pswitch_6
    const-wide/16 v2, 0x2

    goto :goto_4

    :pswitch_7
    const-wide/16 v2, 0x7

    goto :goto_4

    :pswitch_8
    const-wide/16 v2, 0x4

    goto :goto_4

    :pswitch_9
    const-wide/16 v2, 0x3

    goto :goto_4

    :cond_10
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_11
    add-long/2addr v6, v8

    add-long/2addr v6, v10

    .line 106
    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xc3f -> :sswitch_b
        0xe81 -> :sswitch_a
        0x17c1a -> :sswitch_9
        0x17dc1 -> :sswitch_8
        0x19290 -> :sswitch_7
        0x1a198 -> :sswitch_6
        0x1a712 -> :sswitch_5
        0x1a91a -> :sswitch_4
        0x1bbe7 -> :sswitch_3
        0x1bfa0 -> :sswitch_2
        0x2e944a -> :sswitch_1
        0x614c7eb -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_8
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
