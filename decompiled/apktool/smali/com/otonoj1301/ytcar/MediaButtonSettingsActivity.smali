.class public final Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MediaButtonSettingsActivity.java"


# instance fields
.field private final expandedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetexpandedKeys(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->expandedKeys:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrenderButtons(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->renderButtons()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowActionDialog(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->showActionDialog(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->expandedKeys:Ljava/util/Set;

    return-void
.end method

.method private addPressRow(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;IIII)V
    .locals 7

    .line 179
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 180
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 181
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 182
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 183
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 184
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 185
    if-eqz p8, :cond_0

    .line 186
    invoke-virtual {v0, p8}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 189
    :cond_0
    new-instance p8, Landroid/widget/TextView;

    invoke-direct {p8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {p8, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    invoke-virtual {p8, p5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 192
    const/high16 p5, 0x41500000    # 13.0f

    invoke-virtual {p8, p5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 193
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p5, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p8, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    invoke-static {p0, p2, p3}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 196
    const-string p8, "none"

    invoke-virtual {p8, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p8

    .line 197
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 198
    invoke-static {p5}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    if-eqz p8, :cond_1

    goto :goto_0

    :cond_1
    move p6, p7

    :goto_0
    invoke-virtual {v1, p6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    const/high16 p5, 0x41400000    # 12.0f

    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    xor-int/lit8 p5, p8, 0x1

    const/4 p6, 0x0

    invoke-virtual {v1, p6, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 202
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance p5, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;

    invoke-direct {p5, p0, p2, p3, p4}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;-><init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    return-void
.end method

.method private buildSummary(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)Ljava/lang/String;
    .locals 4

    .line 253
    const-string v0, "single"

    invoke-static {p0, p1, v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 254
    const-string v1, "double"

    invoke-static {p0, p1, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 255
    const-string v2, "long"

    invoke-static {p0, p1, v2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 256
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    const-string v3, "B\u1ea5m: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    const-string v0, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 259
    const-string v3, " \u00b7 \u0110\u00fap: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 262
    const-string v0, " \u00b7 Gi\u1eef: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dp(I)I
    .locals 1

    .line 280
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private renderButtons()V
    .locals 22

    .line 58
    move-object/from16 v0, p0

    const-string v1, "media_button_settings_list"

    const-string v2, "id"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/LinearLayout;

    .line 59
    if-nez v9, :cond_0

    .line 60
    return-void

    .line 62
    :cond_0
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 64
    const-string v1, "phone_card_background"

    const-string v2, "drawable"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 65
    const-string v1, "phone_action_button"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 66
    const-string v1, "phone_text"

    const-string v2, "color"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    .line 67
    const-string v1, "phone_muted"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    .line 68
    const-string v1, "phone_accent"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v7

    .line 69
    const-string v1, "phone_border"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v12

    .line 70
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->selectableItemBg()I

    move-result v8

    .line 72
    sget-object v13, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    array-length v14, v13

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v14, :cond_4

    aget-object v2, v13, v1

    .line 73
    iget-object v3, v0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->expandedKeys:Ljava/util/Set;

    iget-object v4, v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 75
    move v4, v1

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    const/4 v15, 0x1

    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 78
    const/16 v15, 0xf

    move/from16 v16, v3

    invoke-direct {v0, v15}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v3

    move/from16 v17, v4

    const/16 v4, 0xe

    move/from16 v18, v10

    invoke-direct {v0, v4}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v15}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v4}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v10, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 79
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x1

    const/4 v3, -0x2

    invoke-direct {v10, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 80
    const/16 v4, 0xa

    invoke-direct {v0, v4}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v3

    iput v3, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 83
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 87
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 88
    if-eqz v8, :cond_1

    .line 89
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 92
    :cond_1
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 93
    const/4 v15, 0x1

    invoke-virtual {v4, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 95
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 96
    move/from16 v19, v8

    iget-object v8, v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->title:Ljava/lang/String;

    invoke-virtual {v15, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 98
    const/high16 v8, 0x41600000    # 14.0f

    invoke-virtual {v15, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 99
    const/4 v8, 0x0

    move/from16 v20, v5

    const/4 v5, 0x1

    invoke-virtual {v15, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 100
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v21, v13

    const/4 v8, -0x1

    const/4 v13, -0x2

    invoke-direct {v5, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-direct {v0, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->buildSummary(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 105
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 106
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v15, -0x2

    invoke-direct {v8, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 107
    const/4 v13, 0x2

    invoke-direct {v0, v13}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 108
    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v5, v13, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 113
    if-eqz v16, :cond_2

    const-string v5, "\u25be"

    goto :goto_1

    :cond_2
    const-string v5, "\u25b8"

    :goto_1
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 116
    const/16 v5, 0x8

    invoke-direct {v0, v5}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v5

    const/4 v13, 0x0

    invoke-virtual {v4, v5, v13, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 117
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v5, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    new-instance v4, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;

    invoke-direct {v4, v0, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;-><init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v4, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    if-eqz v16, :cond_3

    .line 134
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v3, v12}, Landroid/view/View;->setBackgroundColor(I)V

    .line 136
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, 0x1

    invoke-direct {v0, v15}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v5

    const/4 v8, -0x1

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 137
    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 138
    const/4 v8, 0x6

    invoke-direct {v0, v8}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 139
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    const-string v3, "single"

    const-string v4, "B\u1ea5m"

    move v15, v5

    move/from16 v8, v19

    move/from16 v5, v20

    const/4 v13, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->addPressRow(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;IIII)V

    .line 142
    const-string v3, "double"

    const-string v4, "B\u1ea5m \u0111\u00fap"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->addPressRow(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;IIII)V

    .line 143
    const-string v3, "long"

    const-string v4, "Gi\u1eef l\u00e2u"

    invoke-direct/range {v0 .. v8}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->addPressRow(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;IIII)V

    .line 145
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v4, "Kh\u00f4i ph\u1ee5c m\u1eb7c \u0111\u1ecbnh"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 147
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 148
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 149
    const/4 v4, 0x1

    invoke-virtual {v3, v13, v4}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 150
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 151
    invoke-virtual {v3, v11}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 152
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x2a

    invoke-direct {v0, v13}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v13

    const/4 v15, -0x1

    invoke-direct {v4, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 153
    const/16 v15, 0xa

    invoke-direct {v0, v15}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->dp(I)I

    move-result v13

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 154
    new-instance v13, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;

    invoke-direct {v13, v0, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;-><init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)V

    invoke-virtual {v3, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 133
    :cond_3
    move/from16 v8, v19

    move/from16 v5, v20

    .line 165
    :goto_2
    invoke-virtual {v9, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    add-int/lit8 v1, v17, 0x1

    move/from16 v10, v18

    move-object/from16 v13, v21

    goto/16 :goto_0

    .line 167
    :cond_4
    return-void
.end method

.method private resId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 268
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private selectableItemBg()I
    .locals 4

    .line 272
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 273
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 274
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    return v0

    .line 276
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private showActionDialog(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 215
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    array-length v0, v0

    .line 216
    new-array v1, v0, [Ljava/lang/CharSequence;

    .line 217
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 218
    sget-object v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    aget-object v3, v3, v2

    iget-object v3, v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;->label:Ljava/lang/String;

    aput-object v3, v1, v2

    .line 217
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 220
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 221
    invoke-static {v2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionIndex(Ljava/lang/String;)I

    move-result v2

    .line 222
    if-gez v2, :cond_1

    .line 223
    add-int/lit8 v2, v0, -0x1

    .line 226
    :cond_1
    const-string v0, "Theme.YTCar.DialogAlert"

    const-string v3, "style"

    invoke-direct {p0, v0, v3}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 227
    if-eqz v0, :cond_2

    .line 228
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, p0, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    goto :goto_1

    .line 229
    :cond_2
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 231
    :goto_1
    iget-object v0, p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u00b7 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;-><init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)V

    .line 232
    invoke-virtual {p3, v1, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 248
    const-string p2, "Hu\u1ef7"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 249
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 250
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 28
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 29
    const-string p1, "media_button_settings"

    const-string v0, "layout"

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 30
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->setContentView(I)V

    .line 32
    const-string p1, "media_button_settings_root"

    const-string v0, "id"

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 33
    if-eqz p1, :cond_0

    .line 34
    new-instance v1, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$1;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$1;-><init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V

    invoke-static {p1, v1}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 44
    :cond_0
    const-string p1, "media_button_settings_back"

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->resId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 45
    if-eqz p1, :cond_1

    .line 46
    new-instance v0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$2;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$2;-><init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->renderButtons()V

    .line 55
    return-void
.end method
