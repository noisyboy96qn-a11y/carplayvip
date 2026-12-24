.class public final Lcom/otonoj1301/ytcar/account/ActivationClient$Result;
.super Lcom/android/tools/r8/RecordTag;
.source "ActivationClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/account/ActivationClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field private final existingDevice:Z

.field private final remainingActivations:I

.field private final status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->existingDevice:Z

    iget-boolean v1, p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->existingDevice:Z

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations:I

    iget v1, p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations:I

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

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

    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    iget v1, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->existingDevice:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "status",
            "remainingActivations",
            "existingDevice"
        }
    .end annotation

    .line 117
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    iput p2, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations:I

    iput-boolean p3, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->existingDevice:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public existingDevice()Z
    .locals 0

    .line 117
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->existingDevice:Z

    return p0
.end method

.method public final hashCode()I
    .locals 2

    .line 117
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->existingDevice:Z

    iget v1, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations:I

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-static {v0, v1, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(ZILjava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public remainingActivations()I
    .locals 0

    .line 117
    iget p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations:I

    return p0
.end method

.method public status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 117
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    const-string v1, "status;remainingActivations;existingDevice"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
