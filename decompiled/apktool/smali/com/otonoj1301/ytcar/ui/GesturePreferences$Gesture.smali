.class public final Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;
.super Lcom/android/tools/r8/RecordTag;
.source "GesturePreferences.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/GesturePreferences;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Gesture"
.end annotation


# instance fields
.field private final defaultAction:Ljava/lang/String;

.field private final direction:I

.field private final fingers:I

.field private final key:Ljava/lang/String;

.field private final labelRes:I


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    iget v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes:I

    iget v1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers:I

    iget v1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction:I

    iget v1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key:Ljava/lang/String;

    iget-object v1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction:Ljava/lang/String;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction:Ljava/lang/String;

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
    .locals 4

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key:Ljava/lang/String;

    iget v1, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction:Ljava/lang/String;

    iget v3, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "key",
            "labelRes",
            "defaultAction",
            "fingers",
            "direction"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key:Ljava/lang/String;

    iput p2, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes:I

    iput-object p3, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction:Ljava/lang/String;

    iput p4, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers:I

    iput p5, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction:I

    return-void
.end method


# virtual methods
.method public defaultAction()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction:Ljava/lang/String;

    return-object p0
.end method

.method public direction()I
    .locals 0

    .line 35
    iget p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction:I

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public fingers()I
    .locals 0

    .line 35
    iget p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers:I

    return p0
.end method

.method public final hashCode()I
    .locals 4

    .line 35
    iget v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes:I

    iget v1, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers:I

    iget v2, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction:I

    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key:Ljava/lang/String;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(IIILjava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public key()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key:Ljava/lang/String;

    return-object p0
.end method

.method public labelRes()I
    .locals 0

    .line 35
    iget p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes:I

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 35
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    const-string v1, "key;labelRes;defaultAction;fingers;direction"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
