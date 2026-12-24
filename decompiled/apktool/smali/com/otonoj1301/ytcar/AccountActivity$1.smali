.class synthetic Lcom/otonoj1301/ytcar/AccountActivity$1;
.super Ljava/lang/Object;
.source "AccountActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/AccountActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 102
    invoke-static {}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->values()[Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/otonoj1301/ytcar/AccountActivity$1;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    :try_start_0
    sget-object v1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->LIMIT_REACHED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/otonoj1301/ytcar/AccountActivity$1;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    sget-object v1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ACCOUNT_NOT_FOUND:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/otonoj1301/ytcar/AccountActivity$1;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    sget-object v1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->REJECTED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/otonoj1301/ytcar/AccountActivity$1;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    sget-object v1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->NOT_CONFIGURED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
