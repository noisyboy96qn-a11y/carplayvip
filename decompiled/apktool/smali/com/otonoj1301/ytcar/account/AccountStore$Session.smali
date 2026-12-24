.class public final Lcom/otonoj1301/ytcar/account/AccountStore$Session;
.super Lcom/android/tools/r8/RecordTag;
.source "AccountStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/account/AccountStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# instance fields
.field private final deviceId:Ljava/lang/String;

.field private final email:Ljava/lang/String;

.field private final remainingActivations:I


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lcom/otonoj1301/ytcar/account/AccountStore$Session;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/account/AccountStore$Session;

    iget v0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->remainingActivations:I

    iget v1, p1, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->remainingActivations:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email:Ljava/lang/String;

    iget-object v1, p1, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->deviceId:Ljava/lang/String;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->deviceId:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic $record$getFieldsAsObjects()[Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email:Ljava/lang/String;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->deviceId:Ljava/lang/String;

    iget p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->remainingActivations:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "email",
            "deviceId",
            "remainingActivations"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email:Ljava/lang/String;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->deviceId:Ljava/lang/String;

    iput p3, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->remainingActivations:I

    return-void
.end method


# virtual methods
.method public deviceId()Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->deviceId:Ljava/lang/String;

    return-object p0
.end method

.method public email()Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email:Ljava/lang/String;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 2

    .line 68
    iget v0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->remainingActivations:I

    iget-object v1, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email:Ljava/lang/String;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->deviceId:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public remainingActivations()I
    .locals 0

    .line 68
    iget p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->remainingActivations:I

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 68
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;

    const-string v1, "email;deviceId;remainingActivations"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
