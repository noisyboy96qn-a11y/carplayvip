.class public final Lcom/otonoj1301/ytcar/AccountActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AccountActivity.java"


# static fields
.field private static final MESSENGER_SUPPORT:Ljava/lang/String; = "https://m.me/1299837359887475"


# instance fields
.field private accounts:Lcom/otonoj1301/ytcar/account/AccountStore;

.field private activations:Lcom/otonoj1301/ytcar/account/ActivationClient;

.field private email:Landroid/widget/EditText;

.field private error:Landroid/widget/TextView;

.field private submit:Landroid/widget/Button;


# direct methods
.method public static synthetic $r8$lambda$CMtdQreDmB35Wti9h87IOxSXQvU(Lcom/otonoj1301/ytcar/AccountActivity;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$onCreate$2(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$CR6vR-q4lg9JWdE-F0Z3Zyf2K7M(Lcom/otonoj1301/ytcar/AccountActivity;Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$verify$0(Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QjBQg2RdM--pgOclCDkSdL_ALSE(Lcom/otonoj1301/ytcar/AccountActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$showTerms$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YQ6xjW6jaHTvZKM8GEBnx1UIgYI(Lcom/otonoj1301/ytcar/AccountActivity;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$showTerms$2(Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e-T3VHW3mRkIkwtIJ8vi_IG3XKo(Lcom/otonoj1301/ytcar/AccountActivity;Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$showTerms$0(Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iwe7i2wk4NNfwyxE4uN7QRYUm0A(Lcom/otonoj1301/ytcar/AccountActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$onCreate$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jLESS7usnyQ0wMSbTBMAJI8Qs8k(Lcom/otonoj1301/ytcar/AccountActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uYbegI08L-NtMNE_3xLwVwC8hrU(Lcom/otonoj1301/ytcar/AccountActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->lambda$onCreate$4()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 4

    .line 42
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    .line 43
    iget v1, v0, Landroidx/core/graphics/Insets;->left:I

    iget v2, v0, Landroidx/core/graphics/Insets;->top:I

    iget v3, v0, Landroidx/core/graphics/Insets;->right:I

    iget v0, v0, Landroidx/core/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->submit()V

    return-void
.end method

.method private synthetic lambda$onCreate$2(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-eq p2, p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 54
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->submit()V

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$onCreate$3(Landroid/view/View;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->openMessengerSupport()V

    return-void
.end method

.method private synthetic lambda$onCreate$4()V
    .locals 2

    .line 62
    sget v0, Lcom/otonoj1301/ytcar/R$id;->account_content:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 63
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->verifyStoredSession()V

    return-void
.end method

.method private synthetic lambda$showTerms$0(Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 1

    .line 141
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 142
    :cond_0
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const v0, 0x106000d

    invoke-virtual {p2, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 143
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 144
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    iget p2, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p2, p2

    const v0, 0x3f6b851f    # 0.92f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p0, p0

    const v0, 0x3f570a3d    # 0.84f

    mul-float/2addr p0, v0

    .line 145
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 144
    invoke-virtual {p1, p2, p0}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method static synthetic lambda$showTerms$1(Landroid/widget/Button;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 149
    invoke-virtual {p0, p2}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private synthetic lambda$showTerms$2(Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 151
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/TermsAcceptance;->accept(Landroid/content/Context;)V

    .line 152
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 153
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$showTerms$3(Landroid/view/View;)V
    .locals 0

    .line 155
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->finishAndRemoveTask()V

    return-void
.end method

.method private synthetic lambda$verify$0(Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 4

    .line 89
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->submit:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 91
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->submit:Landroid/widget/Button;

    sget v2, Lcom/otonoj1301/ytcar/R$string;->account_login_action:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    .line 92
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object v0

    sget-object v2, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->AUTHORIZED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    .line 101
    iget-object v3, p0, Lcom/otonoj1301/ytcar/AccountActivity;->accounts:Lcom/otonoj1301/ytcar/account/AccountStore;

    if-ne v0, v2, :cond_2

    .line 93
    invoke-static {p0}, Lcom/otonoj1301/ytcar/account/DeviceIdentity;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations()I

    move-result p2

    .line 93
    invoke-virtual {v3, p1, v0, p2}, Lcom/otonoj1301/ytcar/account/AccountStore;->saveActivation(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 95
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_unavailable:I

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->showError(I)V

    return-void

    .line 98
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->openApplication()V

    return-void

    .line 101
    :cond_2
    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/account/AccountStore;->invalidate()V

    .line 102
    sget-object p1, Lcom/otonoj1301/ytcar/AccountActivity$1;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object p2

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v1, :cond_5

    const/4 p2, 0x2

    if-eq p1, p2, :cond_4

    const/4 p2, 0x3

    if-eq p1, p2, :cond_4

    const/4 p2, 0x4

    if-eq p1, p2, :cond_3

    .line 106
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_network_error:I

    goto :goto_0

    .line 105
    :cond_3
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_server_not_configured:I

    goto :goto_0

    .line 104
    :cond_4
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_not_found:I

    goto :goto_0

    .line 103
    :cond_5
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_activation_limit_reached:I

    .line 108
    :goto_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->showError(I)V

    :cond_6
    :goto_1
    return-void
.end method

.method private openApplication()V
    .locals 3

    .line 160
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 161
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/otonoj1301/ytcar/MainActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 165
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 167
    :cond_0
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/AccountActivity;->startActivity(Landroid/content/Intent;)V

    .line 168
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->finish()V

    return-void
.end method

.method private openMessengerSupport()V
    .locals 3

    .line 129
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://m.me/1299837359887475"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/AccountActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 131
    :catch_0
    sget v0, Lcom/otonoj1301/ytcar/R$string;->account_messenger_unavailable:I

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private setVersionLabel()V
    .locals 3

    .line 119
    :try_start_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 120
    sget v1, Lcom/otonoj1301/ytcar/R$id;->account_version:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v2, Lcom/otonoj1301/ytcar/R$string;->account_version_format:I

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 121
    invoke-virtual {p0, v2, v0}, Lcom/otonoj1301/ytcar/AccountActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 120
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 123
    :catch_0
    sget v0, Lcom/otonoj1301/ytcar/R$id;->account_version:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private showError(I)V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->error:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 114
    iget-object p0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->error:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private showTerms(Ljava/lang/Runnable;)V
    .locals 5

    .line 136
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$layout;->dialog_terms:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 137
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    const/4 v2, 0x0

    .line 138
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    .line 139
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 140
    new-instance v2, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v1}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda6;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 147
    sget v2, Lcom/otonoj1301/ytcar/R$id;->terms_agreement:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 148
    sget v3, Lcom/otonoj1301/ytcar/R$id;->terms_accept:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 149
    new-instance v4, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda7;

    invoke-direct {v4, v3}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda7;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 150
    new-instance v2, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v1, p1}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda8;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    sget p1, Lcom/otonoj1301/ytcar/R$id;->terms_decline:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda9;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private submit()V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->email:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->error:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 76
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->email:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/otonoj1301/ytcar/account/AccountStore;->normalizeEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    sget-object v1, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_0

    .line 78
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->email:Landroid/widget/EditText;

    sget v1, Lcom/otonoj1301/ytcar/R$string;->account_email_invalid:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/AccountActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 81
    :cond_0
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/AccountActivity;->verify(Ljava/lang/String;)V

    return-void
.end method

.method private verify(Ljava/lang/String;)V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->submit:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 86
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->submit:Landroid/widget/Button;

    sget v1, Lcom/otonoj1301/ytcar/R$string;->account_checking:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 87
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->error:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->activations:Lcom/otonoj1301/ytcar/account/ActivationClient;

    new-instance v1, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient;->verify(Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;)V

    return-void
.end method

.method private verifyStoredSession()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->accounts:Lcom/otonoj1301/ytcar/account/AccountStore;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/AccountStore;->session()Lcom/otonoj1301/ytcar/account/AccountStore$Session;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/AccountActivity;->verify(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 36
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 37
    new-instance p1, Lcom/otonoj1301/ytcar/account/AccountStore;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/account/AccountStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->accounts:Lcom/otonoj1301/ytcar/account/AccountStore;

    .line 38
    new-instance p1, Lcom/otonoj1301/ytcar/account/ActivationClient;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/account/ActivationClient;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->activations:Lcom/otonoj1301/ytcar/account/ActivationClient;

    .line 39
    sget p1, Lcom/otonoj1301/ytcar/R$layout;->account:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->setContentView(I)V

    .line 40
    sget p1, Lcom/otonoj1301/ytcar/R$id;->account_root:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 41
    new-instance v0, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 46
    sget p1, Lcom/otonoj1301/ytcar/R$id;->account_email:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->email:Landroid/widget/EditText;

    .line 47
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->accounts:Lcom/otonoj1301/ytcar/account/AccountStore;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/AccountStore;->rememberedEmail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 48
    sget p1, Lcom/otonoj1301/ytcar/R$id;->account_error:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->error:Landroid/widget/TextView;

    .line 49
    sget p1, Lcom/otonoj1301/ytcar/R$id;->account_submit:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->submit:Landroid/widget/Button;

    .line 50
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->setVersionLabel()V

    .line 51
    iget-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->submit:Landroid/widget/Button;

    new-instance v0, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda2;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    iget-object p1, p0, Lcom/otonoj1301/ytcar/AccountActivity;->email:Landroid/widget/EditText;

    new-instance v0, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda3;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 57
    sget p1, Lcom/otonoj1301/ytcar/R$id;->account_messenger_support:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda4;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/TermsAcceptance;->accepted(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 60
    sget p1, Lcom/otonoj1301/ytcar/R$id;->account_content:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 61
    new-instance p1, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/AccountActivity$$ExternalSyntheticLambda5;-><init>(Lcom/otonoj1301/ytcar/AccountActivity;)V

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/AccountActivity;->showTerms(Ljava/lang/Runnable;)V

    return-void

    .line 65
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/AccountActivity;->verifyStoredSession()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/otonoj1301/ytcar/AccountActivity;->activations:Lcom/otonoj1301/ytcar/account/ActivationClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/ActivationClient;->close()V

    .line 173
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method
