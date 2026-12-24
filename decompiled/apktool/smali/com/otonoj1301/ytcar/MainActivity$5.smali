.class Lcom/otonoj1301/ytcar/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/MainActivity;->showDonateQr()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private formatting:Z

.field private removedSeparatorAt:I

.field final synthetic this$0:Lcom/otonoj1301/ytcar/MainActivity;

.field final synthetic val$amountField:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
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

    .line 794
    iput-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->val$amountField:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 796
    iput p1, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->removedSeparatorAt:I

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 5

    .line 804
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->formatting:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 805
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->formatting:Z

    const/4 v0, 0x0

    .line 807
    :try_start_0
    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->val$amountField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    if-gez v1, :cond_1

    .line 808
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v1

    :cond_1
    move v2, v0

    .line 810
    :goto_0
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 811
    invoke-interface {p1, v1}, Landroid/text/Editable;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 813
    :cond_3
    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->removedSeparatorAt:I

    if-lez v1, :cond_4

    add-int/lit8 v3, v1, -0x1

    invoke-interface {p1, v3, v1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 814
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "."

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 815
    const-string v3, "(\\d)(?=(\\d{3})+$)"

    const-string v4, "$1."

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 816
    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-interface {p1, v0, v3, v1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 817
    :cond_5
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v1

    :cond_6
    :goto_1
    if-lez v1, :cond_7

    if-lez v2, :cond_7

    add-int/lit8 v1, v1, -0x1

    .line 820
    invoke-interface {p1, v1}, Landroid/text/Editable;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_7
    if-lez v1, :cond_8

    add-int/lit8 v2, v1, -0x1

    .line 822
    invoke-interface {p1, v2}, Landroid/text/Editable;->charAt(I)C

    move-result p1

    const/16 v2, 0x2e

    if-ne p1, v2, :cond_8

    add-int/lit8 v1, v1, -0x1

    .line 823
    :cond_8
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->val$amountField:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 825
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->formatting:Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->formatting:Z

    .line 826
    throw p1
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1

    .line 799
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->formatting:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    if-nez p4, :cond_0

    .line 800
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 p3, 0x2e

    if-ne p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    :goto_0
    iput p2, p0, Lcom/otonoj1301/ytcar/MainActivity$5;->removedSeparatorAt:I

    :cond_1
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
