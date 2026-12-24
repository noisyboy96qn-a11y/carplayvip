.class public final Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;
.super Lcom/android/tools/r8/RecordTag;
.source "GesturePreferences.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/GesturePreferences;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Action"
.end annotation


# instance fields
.field private final id:Ljava/lang/String;

.field private final labelRes:I


# direct methods
.method private synthetic $record$equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    iget v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes:I

    iget v1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes:I

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id:Ljava/lang/String;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id:Ljava/lang/String;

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
    .locals 1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id:Ljava/lang/String;

    iget p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "id",
            "labelRes"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Lcom/android/tools/r8/RecordTag;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id:Ljava/lang/String;

    iput p2, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->$record$equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes:I

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(ILjava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public id()Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id:Ljava/lang/String;

    return-object p0
.end method

.method public labelRes()I
    .locals 0

    .line 34
    iget p0, p0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes:I

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 34
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->$record$getFieldsAsObjects()[Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v1, "id;labelRes"

    invoke-static {p0, v0, v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m([Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
