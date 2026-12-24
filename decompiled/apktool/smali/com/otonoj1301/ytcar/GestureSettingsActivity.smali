.class public final Lcom/otonoj1301/ytcar/GestureSettingsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "GestureSettingsActivity.java"


# direct methods
.method public static synthetic $r8$lambda$WSn_a4sf_LKqSqnUIrUtYR3saoI(Lcom/otonoj1301/ytcar/GestureSettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ud1ADYNsBR5OYV4Wx9Mhhwa43Jc(Lcom/otonoj1301/ytcar/GestureSettingsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->lambda$onCreate$2(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 95
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 4

    .line 25
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    .line 26
    iget v1, v0, Landroidx/core/graphics/Insets;->left:I

    iget v2, v0, Landroidx/core/graphics/Insets;->top:I

    iget v3, v0, Landroidx/core/graphics/Insets;->right:I

    iget v0, v0, Landroidx/core/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$onCreate$2(Landroid/view/View;)V
    .locals 0

    .line 31
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->reset(Landroid/content/Context;)V

    .line 32
    new-instance p1, Landroid/app/backup/BackupManager;

    invoke-direct {p1, p0}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/backup/BackupManager;->dataChanged()V

    .line 33
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->renderGestures()V

    return-void
.end method

.method private renderGestures()V
    .locals 15

    .line 39
    sget v0, Lcom/otonoj1301/ytcar/R$id;->gesture_settings_list:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 40
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 41
    sget-object v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    array-length v1, v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    .line 43
    sget-object v5, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 44
    :cond_0
    sget-object v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->GESTURES:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    array-length v4, v1

    move v5, v3

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v1, v5

    .line 45
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 46
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 47
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    const/4 v9, 0x6

    .line 48
    invoke-direct {p0, v9}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v7, v3, v10, v3, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 51
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(I)V

    .line 52
    sget v10, Lcom/otonoj1301/ytcar/R$color;->phone_text:I

    invoke-static {p0, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41500000    # 13.0f

    .line 53
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 54
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->actionIndex(Ljava/lang/String;)I

    move-result v10

    .line 58
    sget v13, Lcom/otonoj1301/ytcar/R$string;->gesture_settings_suggestion:I

    sget-object v14, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    aget-object v10, v14, v10

    .line 59
    invoke-virtual {v10}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->labelRes()I

    move-result v10

    invoke-virtual {p0, v10}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    .line 58
    invoke-virtual {p0, v13, v10}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    sget v10, Lcom/otonoj1301/ytcar/R$color;->phone_muted:I

    invoke-static {p0, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41300000    # 11.0f

    .line 61
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 62
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v13, 0x2

    .line 63
    invoke-direct {p0, v13}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->dp(I)I

    move-result v14

    iput v14, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 64
    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v9, Landroid/widget/Spinner;

    invoke-direct {v9, p0, v8}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    .line 67
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/Spinner;->setTag(Ljava/lang/Object;)V

    .line 68
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->labelRes()I

    move-result v8

    invoke-virtual {p0, v8}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/Spinner;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 69
    new-instance v8, Landroid/widget/ArrayAdapter;

    const v10, 0x1090008

    invoke-direct {v8, p0, v10, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v10, 0x1090009

    .line 71
    invoke-virtual {v8, v10}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 72
    invoke-virtual {v9, v8}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 73
    invoke-static {p0, v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->action(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)Ljava/lang/String;

    move-result-object v8

    .line 74
    invoke-static {v8}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->actionIndex(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v9, v8, v3}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 75
    new-instance v8, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;

    invoke-direct {v8, p0, v6}, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;-><init>(Lcom/otonoj1301/ytcar/GestureSettingsActivity;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V

    invoke-virtual {v9, v8}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 87
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x30

    invoke-direct {p0, v8}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 88
    invoke-direct {p0, v13}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->dp(I)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 89
    invoke-virtual {v7, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 21
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    sget p1, Lcom/otonoj1301/ytcar/R$layout;->gesture_settings:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->setContentView(I)V

    .line 23
    sget p1, Lcom/otonoj1301/ytcar/R$id;->gesture_settings_root:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 29
    sget p1, Lcom/otonoj1301/ytcar/R$id;->gesture_settings_back:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/otonoj1301/ytcar/GestureSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    sget p1, Lcom/otonoj1301/ytcar/R$id;->gesture_settings_reset:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/otonoj1301/ytcar/GestureSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/GestureSettingsActivity;->renderGestures()V

    return-void
.end method
