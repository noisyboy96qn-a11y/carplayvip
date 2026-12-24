.class public final Lcom/google/android/apps/auto/sdk/ui/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/ui/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static CarAppTheme:[I = null

.field public static CarAppTheme_carButtonStyle:I = 0x0

.field public static CarAppTheme_carCardStyle:I = 0x1

.field public static CarAppTheme_carTextViewStyle:I = 0x2

.field public static CardView:[I = null

.field public static CardView_android_minHeight:I = 0x1

.field public static CardView_android_minWidth:I = 0x0

.field public static CardView_cardBackgroundColor:I = 0x2

.field public static CardView_cardCornerRadius:I = 0x3

.field public static CardView_cardElevation:I = 0x4

.field public static CardView_cardMaxElevation:I = 0x5

.field public static CardView_cardPreventCornerOverlap:I = 0x6

.field public static CardView_cardUseCompatPadding:I = 0x7

.field public static CardView_contentPadding:I = 0x8

.field public static CardView_contentPaddingBottom:I = 0x9

.field public static CardView_contentPaddingLeft:I = 0xa

.field public static CardView_contentPaddingRight:I = 0xb

.field public static CardView_contentPaddingTop:I = 0xc

.field public static DrawerArrowDrawable:[I = null

.field public static DrawerArrowDrawable_carArrowBarSize:I = 0x0

.field public static DrawerArrowDrawable_carArrowColor:I = 0x1

.field public static DrawerArrowDrawable_carArrowDrawableSize:I = 0x2

.field public static DrawerArrowDrawable_carArrowGapBetweenBars:I = 0x3

.field public static DrawerArrowDrawable_carArrowMiddleBarSize:I = 0x4

.field public static DrawerArrowDrawable_carArrowSpinBars:I = 0x5

.field public static DrawerArrowDrawable_carArrowThickness:I = 0x6

.field public static DrawerArrowDrawable_carArrowTopBottomBarSize:I = 0x7

.field public static FloatingActionButton:[I = null

.field public static FloatingActionButton_buttonType:I = 0x0

.field public static FloatingActionButton_focusGainedAnimation:I = 0x1

.field public static FloatingActionButton_focusLostAnimation:I = 0x2

.field public static MaxWidthLayout:[I = null

.field public static MaxWidthLayout_carMaxWidth:I = 0x0

.field public static PagedListView:[I = null

.field public static PagedListView_fadeLastItem:I = 0x0

.field public static PagedListView_glowColor:I = 0x1

.field public static PagedListView_offsetRows:I = 0x2

.field public static PagedListView_rightGutterEnabled:I = 0x3

.field public static PagedListView_scrollBarEnabled:I = 0x4


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const v0, 0x7f040051

    const v1, 0x7f040054

    const v2, 0x7f040050

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->CarAppTheme:[I

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->CardView:[I

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->DrawerArrowDrawable:[I

    const v0, 0x7f04009b

    const v1, 0x7f04009c

    const v2, 0x7f040047

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->FloatingActionButton:[I

    const v0, 0x7f040053

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->MaxWidthLayout:[I

    const v0, 0x7f0400ed

    const v1, 0x7f0400ee

    const v2, 0x7f040099

    const v3, 0x7f0400aa

    const v4, 0x7f0400d7

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/apps/auto/sdk/ui/R$styleable;->PagedListView:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x101013f
        0x1010140
        0x7f040055
        0x7f040056
        0x7f040057
        0x7f040058
        0x7f040059
        0x7f04005a
        0x7f040077
        0x7f040078
        0x7f040079
        0x7f04007a
        0x7f04007b
    .end array-data

    :array_1
    .array-data 4
        0x7f040048
        0x7f040049
        0x7f04004a
        0x7f04004b
        0x7f04004c
        0x7f04004d
        0x7f04004e
        0x7f04004f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
