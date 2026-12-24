.class Lcom/otonoj1301/ytcar/MainActivity$6;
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
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MainActivity;

.field final synthetic val$amountField:Landroid/widget/EditText;

.field final synthetic val$content:Landroid/view/View;

.field final synthetic val$messageField:Landroid/widget/EditText;

.field final synthetic val$preset100:Landroid/widget/Button;

.field final synthetic val$preset20:Landroid/widget/Button;

.field final synthetic val$preset50:Landroid/widget/Button;

.field final synthetic val$result:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;Landroid/view/View;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 856
    iput-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$result:Landroid/view/View;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$content:Landroid/view/View;

    iput-object p4, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$messageField:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$amountField:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$preset20:Landroid/widget/Button;

    iput-object p7, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$preset50:Landroid/widget/Button;

    iput-object p8, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$preset100:Landroid/widget/Button;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 4

    .line 859
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$result:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 860
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$fputpendingDonationImage(Lcom/otonoj1301/ytcar/MainActivity;Landroid/graphics/Bitmap;)V

    .line 861
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$content:Landroid/view/View;

    sget p2, Lcom/otonoj1301/ytcar/R$id;->donation_message_count:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$messageField:Landroid/widget/EditText;

    .line 862
    invoke-virtual {p3}, Landroid/widget/EditText;->length()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "/45"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 861
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    :try_start_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$amountField:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/DonationQr;->parseAmount(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-wide/16 p1, -0x1

    .line 869
    :goto_0
    iget-object p3, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$preset20:Landroid/widget/Button;

    const-wide/16 v0, 0x4e20

    cmp-long p4, p1, v0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p4, :cond_0

    move p4, v0

    goto :goto_1

    :cond_0
    move p4, v1

    :goto_1
    invoke-virtual {p3, p4}, Landroid/widget/Button;->setSelected(Z)V

    .line 870
    iget-object p3, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$preset50:Landroid/widget/Button;

    const-wide/32 v2, 0xc350

    cmp-long p4, p1, v2

    if-nez p4, :cond_1

    move p4, v0

    goto :goto_2

    :cond_1
    move p4, v1

    :goto_2
    invoke-virtual {p3, p4}, Landroid/widget/Button;->setSelected(Z)V

    .line 871
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$6;->val$preset100:Landroid/widget/Button;

    const-wide/32 p3, 0x186a0

    cmp-long p1, p1, p3

    if-nez p1, :cond_2

    goto :goto_3

    :cond_2
    move v0, v1

    :goto_3
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setSelected(Z)V

    return-void
.end method
