.class public final Lcom/otonoj1301/ytcar/ui/PhoneGreeting;
.super Ljava/lang/Object;
.source "PhoneGreeting.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static forHour(I)I
    .locals 2

    const/4 v0, 0x5

    const/16 v1, 0xb

    if-lt p0, v0, :cond_0

    if-ge p0, v1, :cond_0

    .line 9
    sget p0, Lcom/otonoj1301/ytcar/R$string;->phone_greeting_morning:I

    return p0

    :cond_0
    const/16 v0, 0xd

    if-lt p0, v1, :cond_1

    if-ge p0, v0, :cond_1

    .line 10
    sget p0, Lcom/otonoj1301/ytcar/R$string;->phone_greeting_noon:I

    return p0

    :cond_1
    const/16 v1, 0x12

    if-lt p0, v0, :cond_2

    if-ge p0, v1, :cond_2

    .line 11
    sget p0, Lcom/otonoj1301/ytcar/R$string;->phone_greeting_afternoon:I

    return p0

    :cond_2
    if-lt p0, v1, :cond_3

    const/16 v0, 0x16

    if-ge p0, v0, :cond_3

    .line 12
    sget p0, Lcom/otonoj1301/ytcar/R$string;->phone_greeting_evening:I

    return p0

    .line 13
    :cond_3
    sget p0, Lcom/otonoj1301/ytcar/R$string;->phone_greeting_night:I

    return p0
.end method
