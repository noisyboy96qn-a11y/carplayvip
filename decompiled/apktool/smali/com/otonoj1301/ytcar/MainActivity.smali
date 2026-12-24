.class public final Lcom/otonoj1301/ytcar/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/otonoj1301/ytcar/ui/UiHost;


# static fields
.field public static final ACTION_VOICE_PERMISSION_GRANTED:Ljava/lang/String; = "com.ltdat.ytcar.VOICE_PERMISSION_GRANTED"

.field public static final EXTRA_REQUEST_VOICE_PERMISSION:Ljava/lang/String; = "com.ltdat.ytcar.REQUEST_VOICE_PERMISSION"

.field public static final EXTRA_SHOW_PLAYER:Ljava/lang/String; = "com.ltdat.ytcar.SHOW_PLAYER"

.field private static final MESSENGER_SUPPORT:Ljava/lang/String; = "https://m.me/1299837359887475"

.field private static final PAGE_HOME:I = 0x0

.field private static final PAGE_SCREEN:I = 0x1

.field private static final PAGE_SETTINGS:I = 0x2

.field private static final TIKTOK_CHANNEL:Ljava/lang/String; = "https://www.tiktok.com/@ytcar888"

.field private static final VOICE_PERMISSION_REQUEST:I = 0x15


# instance fields
.field private activationCheckInProgress:Z

.field private activationClient:Lcom/otonoj1301/ytcar/account/ActivationClient;

.field private appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

.field private automaticUpdateChecked:Z

.field private bookmarkKeyboardVisible:Z

.field private bookmarkScrollBeforeKeyboard:I

.field private bookmarkScrollCaptured:Z

.field private bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

.field private final clockReceiver:Landroid/content/BroadcastReceiver;

.field private currentPage:I

.field private donationSaveAfterPermission:Ljava/lang/Runnable;

.field private donationSaveInProgress:Z

.field private final donationStoragePermission:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private faviconLoader:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

.field private final firstQrImagePicker:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroidx/activity/result/PickVisualMediaRequest;",
            ">;"
        }
    .end annotation
.end field

.field private pendingDonationImage:Landroid/graphics/Bitmap;

.field private permissionGranted:Ljava/lang/Runnable;

.field private resumed:Z

.field private screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field private tabIndicatorReady:Z

.field private updateFlowStarted:Z

.field private final updateLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroidx/activity/result/IntentSenderRequest;",
            ">;"
        }
    .end annotation
.end field

.field private updateReadyDialogShown:Z

.field private final updateStateListener:Lcom/google/android/play/core/install/InstallStateUpdatedListener;


# direct methods
.method public static synthetic $r8$lambda$-DbbFQ1CqEEKO-9tPsve8ZIAzMM(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$19(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$-NCdBqjCtx0AXYNxcsQaZDKyh0E(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$8(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$-pivHo-iAj-BYRZ775Nqq2i9jAE(Lcom/otonoj1301/ytcar/MainActivity;Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onResume$0(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4LtIYhzOLRBT99bFwdE4M2eJdLk(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showDonateQr$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5EHe_GYee-NKPb7ySjJKx8OEsuY(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7wyrfW8r2ljjj1dzbQAhGBtoSvQ(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8KisJ4rvLoiECOxrr8Umn8hoiOU(Lcom/otonoj1301/ytcar/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showUpdateReady$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$9HzLfC0ZLAirpxpGa455BI9U3w4(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9QWZgeWdBHe1qXqIfb-WEiAKJBQ(Lcom/otonoj1301/ytcar/MainActivity;Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$saveDonationToGallery$0(Landroid/graphics/Bitmap;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9jyQ-95yBm6CFGPkdatNi1bQl4U(Lcom/otonoj1301/ytcar/MainActivity;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$new$3(Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BUoQXnhwbCmjwAxIH4WA5xPPLfo(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->requestPhoneVoicePermission()V

    return-void
.end method

.method public static synthetic $r8$lambda$B_AN5c_OMRkWnbyhFUICbZK-jSY(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;IIIIIIII)V
    .locals 0

    invoke-direct/range {p0 .. p9}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$4(Landroid/view/View;IIIIIIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$CNEwEnnXoIeJTzjD32mUK5xRep0(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/EditText;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showEditBookmark$0(Landroid/widget/EditText;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HNjBLIu1AbYImtcrUXYQDCKVZDM(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$1(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$II5lFz455unPzKzH2X1rRabHf-4(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JhwS4JZ1LWTVjhVP7GZmMSsVNm0(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$2(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KGeIBtLOZVPoid3ikhIn6c-zbos(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$14(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MVdkI_Jm3v9xN4Ry_6PCATU4btA(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$9(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MfPvVj9TRsvePThyJlKDWOTKEbk(Lcom/otonoj1301/ytcar/MainActivity;Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showDonateQr$5(Landroid/graphics/Bitmap;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R-Fh4xwne2Uxr88ZUAkY5RHOk_I(Lcom/otonoj1301/ytcar/MainActivity;Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showTermsIfNeeded$0(Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RxDNNYmx_pcpGMBAkXb5XBhdfPc(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$5(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SlTpe4JqvexiS5GfNSR49hrNJ9I(Lcom/otonoj1301/ytcar/MainActivity;ZLcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$checkForUpdate$0(ZLcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XTNj7U5h7vF7XXtYb_eYTunre1k(Lcom/otonoj1301/ytcar/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$confirmLogout$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZG_rfR-k6tlROAHaTWdhp3aE0Ac(Lcom/otonoj1301/ytcar/MainActivity;Lcom/google/android/play/core/install/InstallState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$new$5(Lcom/google/android/play/core/install/InstallState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZLR8H_Xv7yCK9QXkNMs5NQs6Mtk(Lcom/otonoj1301/ytcar/MainActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showUpdateReady$1(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bdIvU8sSXxczz6gHuC6GKYj8I-o(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$15(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ckX69sGeV_WdRNA8kBdIPdsm8c8(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-direct/range {p0 .. p10}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showDonateQr$6(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dBZbnaOf1WPUF0KZytHaKnwSAxk(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$requestPhoneVoicePermission$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$fBj3NPBM-k63ui-07qAcUsMCN8s(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showTermsIfNeeded$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fljg7P7bk-S4R5I6ve--uk3Roes(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$11(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hSv1yJWITw-MNFbOI9EWk8v2108(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showDonateQr$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hlAeapQ3DZOgGMksSTWK7GuObfA(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$5(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hnKbqhSdExFBs34_dAk7GyndSsE(Lcom/otonoj1301/ytcar/MainActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$showTermsIfNeeded$2(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iHDSV99cpAjz6jng0XMsPIiirH0(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$18(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jiZWC0A0HgMxOQhj_BMmu_2iBvg(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$bindQuickAccess$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$joAJDLN_6c3HA1w00r7FhSHzrlA(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$22(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$jw_VFlC69y7VECpzPyx6ALsvSD0(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$10(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kQhOsNmN6S1IrS1HfgyRgwswcMw(Lcom/otonoj1301/ytcar/MainActivity;Landroidx/activity/result/ActivityResult;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$new$4(Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kUzrQOEk-_cWv_o2ItbjBu5_4O8(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$6(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mVDAuYMgJvu0eN0jm90I3q2BD1c(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$7(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oNxpuqaIbMcQxgx5qgmZ2m36ofc(Lcom/otonoj1301/ytcar/MainActivity;ZLjava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$checkForUpdate$1(ZLjava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r3vEFHlxvpSZxIuNjYJ537uoebg(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$12(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rCD3URM9X78LCCwr5f8PpLp9Q-I(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$updateTabIndicator$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$rM0oWMKwJLFW_1hffikjB018OHA(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rqKbxSmfWF2BNtBaCOzS_F5VN3s(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$6(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rr7t2_nq6n94EmS416olzGCqpGA(Lcom/otonoj1301/ytcar/MainActivity;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$new$2(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s_2y-kUOFO1zswYEClfZOfz2sLc(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$16(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$spwRK8NJnCY2d5t7udGo_HU-3Qw(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$saveDonationToGallery$1(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$vQjyNsykwn6fVUpgvmNTT97PMbM(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$17(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wfi4aM7Tie9PHl4PeVmBxjfPLsY(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$renderBookmarks$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xFd9UEWM_-JPoQItRajKGn0sEKo(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->lambda$onCreate$13(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcurrentPage(Lcom/otonoj1301/ytcar/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscreen(Lcom/otonoj1301/ytcar/MainActivity;)Lcom/otonoj1301/ytcar/ui/PlayerScreen;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpendingDonationImage(Lcom/otonoj1301/ytcar/MainActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->pendingDonationImage:Landroid/graphics/Bitmap;

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowHome(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowScreenPreview(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreenPreview()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateGreeting(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateGreeting()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 93
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 107
    iput v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    .line 134
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda68;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationStoragePermission:Landroidx/activity/result/ActivityResultLauncher;

    .line 142
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;-><init>()V

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda69;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->firstQrImagePicker:Landroidx/activity/result/ActivityResultLauncher;

    .line 154
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$1;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->clockReceiver:Landroid/content/BroadcastReceiver;

    .line 157
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult;-><init>()V

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 163
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateStateListener:Lcom/google/android/play/core/install/InstallStateUpdatedListener;

    return-void
.end method

.method private addBookmark()V
    .locals 5

    .line 1040
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_title:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 1041
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_address:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 1042
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->bookmarkAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 1043
    sget v0, Lcom/otonoj1301/ytcar/R$string;->bookmark_invalid:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 1044
    :cond_0
    iget-object v3, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->save(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 1045
    sget v0, Lcom/otonoj1301/ytcar/R$string;->bookmark_limit:I

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1048
    :cond_1
    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1049
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1050
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    .line 1051
    sget v0, Lcom/otonoj1301/ytcar/R$string;->bookmark_saved:I

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private bindQuickAccess(IIILcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V
    .locals 1

    .line 1149
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-nez p4, :cond_0

    const/16 p0, 0x8

    .line 1151
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    const/4 p0, 0x0

    .line 1152
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1155
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1156
    invoke-virtual {p4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1157
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p4}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1158
    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 1159
    sget p2, Lcom/otonoj1301/ytcar/R$drawable;->phone_ic_bookmark_globe:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1160
    iget-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity;->faviconLoader:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    invoke-virtual {p4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;->load(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 1161
    invoke-virtual {p0, p3}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private captureBookmarkScroll()V
    .locals 2

    .line 647
    iget v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkScrollCaptured:Z

    if-nez v0, :cond_1

    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    .line 648
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 649
    :cond_0
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    iput v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkScrollBeforeKeyboard:I

    .line 650
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkScrollCaptured:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private checkForUpdate(Z)V
    .locals 2

    .line 968
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/otonoj1301/ytcar/R$string;->update_checking:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    if-eqz p1, :cond_0

    .line 969
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_check_update:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 970
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    invoke-interface {v0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->getAppUpdateInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Z)V

    .line 971
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda60;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Z)V

    .line 975
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private confirmLogout()V
    .locals 3

    .line 744
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_logout_confirm_title:I

    .line 745
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_logout_confirm_message:I

    .line 746
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_logout_cancel:I

    const/4 v2, 0x0

    .line 747
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_logout:I

    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    .line 748
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 749
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private copyDonationInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 939
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 940
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    .line 939
    invoke-virtual {v0, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 941
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u0110\u00e3 sao ch\u00e9p "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 1237
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private handlePhoneLaunch(Landroid/content/Intent;)V
    .locals 3

    if-nez p1, :cond_0

    goto :goto_0

    .line 351
    :cond_0
    const-string v0, "com.ltdat.ytcar.REQUEST_VOICE_PERMISSION"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 352
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 353
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showSettings()V

    .line 354
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_root:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 357
    :cond_1
    const-string v0, "com.ltdat.ytcar.SHOW_PLAYER"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 358
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    .line 359
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    .line 360
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->openLiveScreen()V

    .line 361
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->handleLaunch(Landroid/content/Intent;)V

    return-void
.end method

.method private handleUpdateInfo(Lcom/google/android/play/core/appupdate/AppUpdateInfo;Z)V
    .locals 4

    .line 983
    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->installStatus()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 984
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget p2, Lcom/otonoj1301/ytcar/R$string;->phone_update_ready:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 985
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showUpdateReady()V

    return-void

    .line 988
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->updateAvailability()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 989
    invoke-virtual {p1, v2}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->isUpdateTypeAllowed(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 990
    sget p2, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    sget v0, Lcom/otonoj1301/ytcar/R$string;->phone_update_available:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 991
    invoke-direct {p0, p1, v2}, Lcom/otonoj1301/ytcar/MainActivity;->startUpdate(Lcom/google/android/play/core/appupdate/AppUpdateInfo;I)V

    return-void

    .line 994
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->updateAvailability()I

    move-result v0

    const/4 v1, 0x2

    const/4 v3, 0x0

    if-eq v0, v1, :cond_2

    .line 995
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget v0, Lcom/otonoj1301/ytcar/R$string;->update_none:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    if-eqz p2, :cond_4

    .line 996
    sget p1, Lcom/otonoj1301/ytcar/R$string;->update_none:I

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 999
    :cond_2
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_update_available:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 1000
    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->updatePriority()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_3

    invoke-virtual {p1, v2}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->isUpdateTypeAllowed(I)Z

    move-result v0

    if-eqz v0, :cond_3

    move v3, v2

    .line 1002
    :cond_3
    invoke-virtual {p1, v3}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->isUpdateTypeAllowed(I)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1003
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget v0, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    if-eqz p2, :cond_4

    .line 1004
    sget p1, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_4
    return-void

    .line 1007
    :cond_5
    invoke-direct {p0, p1, v3}, Lcom/otonoj1301/ytcar/MainActivity;->startUpdate(Lcom/google/android/play/core/appupdate/AppUpdateInfo;I)V

    return-void
.end method

.method private hasPermission(Ljava/lang/String;)Z
    .locals 0

    .line 671
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private keepBookmarkInputVisible()V
    .locals 3

    .line 654
    iget v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    .line 655
    :cond_0
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ScrollView;

    .line 656
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda34;-><init>(Landroid/widget/ScrollView;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic lambda$bindQuickAccess$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    .line 1157
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->openService(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$checkForUpdate$0(ZLcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 2

    .line 972
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_check_update:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 973
    invoke-direct {p0, p2, p1}, Lcom/otonoj1301/ytcar/MainActivity;->handleUpdateInfo(Lcom/google/android/play/core/appupdate/AppUpdateInfo;Z)V

    return-void
.end method

.method private synthetic lambda$checkForUpdate$1(ZLjava/lang/Exception;)V
    .locals 2

    .line 976
    sget p2, Lcom/otonoj1301/ytcar/R$id;->phone_check_update:I

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 977
    sget p2, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    sget v1, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(I)V

    if-eqz p1, :cond_0

    .line 978
    sget p1, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$confirmLogout$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 748
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->logout()V

    return-void
.end method

.method static synthetic lambda$keepBookmarkInputVisible$0(Landroid/widget/ScrollView;)V
    .locals 1

    .line 657
    invoke-virtual {p0}, Landroid/widget/ScrollView;->findFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 658
    invoke-virtual {p0, v0, v0}, Landroid/widget/ScrollView;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$1(Ljava/lang/String;Landroid/content/pm/ServiceInfo;)Z
    .locals 0

    .line 128
    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$new$2(Ljava/lang/Boolean;)V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveAfterPermission:Ljava/lang/Runnable;

    const/4 v1, 0x0

    .line 137
    iput-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveAfterPermission:Ljava/lang/Runnable;

    .line 138
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 139
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "C\u1ea7n quy\u1ec1n l\u01b0u tr\u1eef \u0111\u1ec3 l\u01b0u \u1ea3nh v\u00e0o th\u01b0 vi\u1ec7n tr\u00ean Android 9."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 140
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

.method private synthetic lambda$new$3(Landroid/net/Uri;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 146
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    :catch_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->setFirstQrImage(Landroid/content/Context;Ljava/lang/String;)V

    .line 150
    new-instance p1, Landroid/app/backup/BackupManager;

    invoke-direct {p1, p0}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/backup/BackupManager;->dataChanged()V

    .line 151
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateFirstQrImageSetting()V

    return-void
.end method

.method private synthetic lambda$new$4(Landroidx/activity/result/ActivityResult;)V
    .locals 1

    const/4 v0, 0x0

    .line 159
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateFlowStarted:Z

    .line 160
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getResultCode()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 161
    sget p1, Lcom/otonoj1301/ytcar/R$string;->update_canceled:I

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$new$5(Lcom/google/android/play/core/install/InstallState;)V
    .locals 1

    .line 164
    invoke-virtual {p1}, Lcom/google/android/play/core/install/InstallState;->installStatus()I

    move-result p1

    const/16 v0, 0xb

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showUpdateReady()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 5

    .line 177
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    .line 178
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v1

    invoke-virtual {p2, v1}, Landroidx/core/view/WindowInsetsCompat;->isVisible(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 180
    iget v2, v0, Landroidx/core/graphics/Insets;->bottom:I

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v3

    invoke-virtual {p2, v3}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v3

    iget v3, v3, Landroidx/core/graphics/Insets;->bottom:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_0

    .line 181
    :cond_0
    iget v2, v0, Landroidx/core/graphics/Insets;->bottom:I

    .line 182
    :goto_0
    iget v3, v0, Landroidx/core/graphics/Insets;->left:I

    iget v4, v0, Landroidx/core/graphics/Insets;->top:I

    iget v0, v0, Landroidx/core/graphics/Insets;->right:I

    invoke-virtual {p1, v3, v4, v0, v2}, Landroid/view/View;->setPadding(IIII)V

    if-eqz v1, :cond_1

    .line 183
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkKeyboardVisible:Z

    if-nez p1, :cond_1

    .line 184
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->captureBookmarkScroll()V

    .line 185
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->keepBookmarkInputVisible()V

    goto :goto_1

    :cond_1
    if-nez v1, :cond_2

    .line 186
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkKeyboardVisible:Z

    if-eqz p1, :cond_2

    .line 187
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->restoreBookmarkScroll()V

    .line 189
    :cond_2
    :goto_1
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkKeyboardVisible:Z

    return-object p2
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showHome()V

    return-void
.end method

.method private synthetic lambda$onCreate$10(Landroid/view/View;)V
    .locals 0

    .line 208
    const-string p1, "https://m.me/1299837359887475"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->openExternal(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$11(Landroid/view/View;)V
    .locals 0

    .line 209
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showDonateQr()V

    return-void
.end method

.method private synthetic lambda$onCreate$12(Landroid/view/View;)V
    .locals 0

    .line 210
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    return-void
.end method

.method private synthetic lambda$onCreate$13(Landroid/view/View;)V
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showSettings()V

    return-void
.end method

.method private synthetic lambda$onCreate$14(Landroid/view/View;)V
    .locals 0

    .line 212
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->openLiveScreen()V

    return-void
.end method

.method private synthetic lambda$onCreate$15(Landroid/view/View;)V
    .locals 1

    .line 214
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->firstQrImagePicker:Landroidx/activity/result/ActivityResultLauncher;

    new-instance p1, Landroidx/activity/result/PickVisualMediaRequest$Builder;

    invoke-direct {p1}, Landroidx/activity/result/PickVisualMediaRequest$Builder;-><init>()V

    sget-object v0, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;->INSTANCE:Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;

    .line 215
    invoke-virtual {p1, v0}, Landroidx/activity/result/PickVisualMediaRequest$Builder;->setMediaType(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;)Landroidx/activity/result/PickVisualMediaRequest$Builder;

    move-result-object p1

    .line 216
    invoke-virtual {p1}, Landroidx/activity/result/PickVisualMediaRequest$Builder;->build()Landroidx/activity/result/PickVisualMediaRequest;

    move-result-object p1

    .line 214
    invoke-virtual {p0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onCreate$16(Landroid/view/View;)V
    .locals 0

    .line 217
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->removeFirstQrImage()V

    return-void
.end method

.method private synthetic lambda$onCreate$17(Landroid/view/View;)V
    .locals 1

    .line 231
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/otonoj1301/ytcar/GestureSettingsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onCreate$18(Landroid/view/View;)V
    .locals 0

    .line 232
    const-string p1, "https://m.youtube.com/"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->openService(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$19(Landroid/view/View;)V
    .locals 0

    .line 233
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->restoreDefaultBookmarks()V

    return-void
.end method

.method private synthetic lambda$onCreate$2(Landroid/view/View;)V
    .locals 0

    .line 193
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    return-void
.end method

.method private synthetic lambda$onCreate$22(Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    return-void

    .line 271
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->captureBookmarkScroll()V

    .line 272
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->keepBookmarkInputVisible()V

    return-void
.end method

.method private synthetic lambda$onCreate$3(Landroid/view/View;)V
    .locals 0

    .line 194
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showSettings()V

    return-void
.end method

.method private synthetic lambda$onCreate$4(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-ne p5, p9, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 199
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->tabIndicatorReady:Z

    .line 200
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateTabIndicator()V

    return-void
.end method

.method private synthetic lambda$onCreate$5(Landroid/view/View;)V
    .locals 0

    .line 202
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->addBookmark()V

    return-void
.end method

.method private synthetic lambda$onCreate$6(Landroid/view/View;)V
    .locals 0

    .line 203
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->openPermissionSettings()V

    return-void
.end method

.method private synthetic lambda$onCreate$7(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 204
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->checkForUpdate(Z)V

    return-void
.end method

.method private synthetic lambda$onCreate$8(Landroid/view/View;)V
    .locals 0

    .line 205
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->confirmLogout()V

    return-void
.end method

.method private synthetic lambda$onCreate$9(Landroid/view/View;)V
    .locals 0

    .line 207
    const-string p1, "https://www.tiktok.com/@ytcar888"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->openExternal(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onResume$0(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 2

    .line 1271
    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->installStatus()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1

    .line 1272
    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->updateAvailability()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 1273
    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/MainActivity;->handleUpdateInfo(Lcom/google/android/play/core/appupdate/AppUpdateInfo;Z)V

    return-void
.end method

.method private synthetic lambda$renderBookmarks$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    .line 1086
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->openService(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$renderBookmarks$1(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    .line 1091
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->openService(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$renderBookmarks$2(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    .line 1112
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->showEditBookmark(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    return-void
.end method

.method private synthetic lambda$renderBookmarks$3(Landroid/view/View;)V
    .locals 1

    .line 1118
    sget p1, Lcom/otonoj1301/ytcar/R$string;->bookmark_drag_hint:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$renderBookmarks$4(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1120
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p3

    if-nez p3, :cond_0

    .line 1121
    const-string p3, "bookmark"

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p3

    new-instance v0, Landroid/view/View$DragShadowBuilder;

    invoke-direct {v0, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    .line 1122
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    .line 1121
    invoke-virtual {p2, p3, v0, p0, p1}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$renderBookmarks$5(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 0

    .line 1128
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, p4}, Lcom/otonoj1301/ytcar/MainActivity;->onBookmarkDrag(Landroid/view/View;Ljava/lang/String;Landroid/view/DragEvent;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$renderBookmarks$6(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    .line 1133
    iget-object p2, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->remove(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    return-void
.end method

.method private synthetic lambda$requestPhoneVoicePermission$0()V
    .locals 2

    .line 726
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updatePermissions()V

    .line 727
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.ltdat.ytcar.VOICE_PERMISSION_GRANTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 728
    sget v0, Lcom/otonoj1301/ytcar/R$string;->mic_permission_ready:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$restoreBookmarkScroll$0(Landroid/widget/ScrollView;I)V
    .locals 1

    const/4 v0, 0x0

    .line 667
    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method private synthetic lambda$saveDonationToGallery$0(Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 1

    .line 951
    :try_start_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/otonoj1301/ytcar/ui/DonationImageStore;->save(Landroid/content/ContentResolver;Landroid/graphics/Bitmap;)Landroid/net/Uri;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 957
    :goto_0
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0, p2, p1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda35;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;Z)V

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$saveDonationToGallery$1(Landroid/view/View;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 958
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveInProgress:Z

    .line 959
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 960
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p2, :cond_1

    .line 961
    const-string p1, "\u0110\u00e3 l\u01b0u \u1ea3nh QR v\u00e0o th\u01b0 vi\u1ec7n \u1ea3nh \u00b7 YTCar"

    goto :goto_0

    .line 962
    :cond_1
    const-string p1, "Kh\u00f4ng l\u01b0u \u0111\u01b0\u1ee3c \u1ea3nh QR. H\u00e3y ki\u1ec3m tra dung l\u01b0\u1ee3ng v\u00e0 th\u1eed l\u1ea1i."

    .line 961
    :goto_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 962
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private synthetic lambda$showDonateQr$0(Landroid/view/View;)V
    .locals 1

    .line 840
    const-string p1, "s\u1ed1 t\u00e0i kho\u1ea3n"

    const-string v0, "3822333999"

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/MainActivity;->copyDonationInfo(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$showDonateQr$1(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 841
    const-string p1, "20000"

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showDonateQr$2(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 842
    const-string p1, "50000"

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showDonateQr$3(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 843
    const-string p1, "100000"

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$showDonateQr$4(Landroid/view/View;)V
    .locals 3

    .line 845
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->pendingDonationImage:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 846
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveInProgress:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 847
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_1

    .line 848
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    .line 850
    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0, v0, p1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda54;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/graphics/Bitmap;Landroid/view/View;)V

    iput-object v2, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveAfterPermission:Ljava/lang/Runnable;

    .line 851
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationStoragePermission:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void

    .line 853
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->saveDonationToGallery(Landroid/graphics/Bitmap;Landroid/view/View;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic lambda$showDonateQr$5(Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 0

    .line 850
    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity;->saveDonationToGallery(Landroid/graphics/Bitmap;Landroid/view/View;)V

    return-void
.end method

.method private synthetic lambda$showDonateQr$6(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 9

    move-object/from16 v0, p7

    .line 882
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/DonationQr;->parseAmount(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    .line 889
    :try_start_1
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 890
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 889
    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/ui/DonationQr;->transferNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 897
    :try_start_2
    invoke-static {v3, v4, v5}, Lcom/otonoj1301/ytcar/ui/DonationQr;->payload(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2d0

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/ui/DonationQr;->bitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 898
    invoke-virtual {p4, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 899
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/otonoj1301/ytcar/R$drawable;->donation_logo_techcombank:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 901
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/otonoj1301/ytcar/R$drawable;->donation_logo_vietqr:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 903
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/otonoj1301/ytcar/R$drawable;->donation_logo_napas247:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 905
    invoke-static/range {v2 .. v8}, Lcom/otonoj1301/ytcar/ui/DonationQr;->imageForSaving(Landroid/graphics/Bitmap;JLjava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->pendingDonationImage:Landroid/graphics/Bitmap;
    :try_end_2
    .catch Lcom/google/zxing/WriterException; {:try_start_2 .. :try_end_2} :catch_0

    .line 911
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance p2, Ljava/util/Locale;

    const-string p3, "vi"

    const-string p4, "VN"

    invoke-direct {p2, p3, p4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/text/NumberFormat;->getNumberInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object p2

    invoke-virtual {p2, v3, v4}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0111"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 912
    invoke-virtual {p6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 913
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 914
    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 915
    invoke-virtual/range {p8 .. p8}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 916
    invoke-virtual/range {p8 .. p8}, Landroid/view/View;->clearFocus()V

    .line 917
    new-instance p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;

    move-object/from16 p1, p9

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda58;-><init>(Landroid/widget/ScrollView;Landroid/view/View;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 908
    :catch_0
    const-string p1, "Kh\u00f4ng t\u1ea1o \u0111\u01b0\u1ee3c m\u00e3 QR. H\u00e3y th\u1eed l\u1ea1i."

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 892
    :catch_1
    const-string p0, "T\u00ean v\u00e0 l\u1eddi nh\u1eafn qu\u00e1 d\u00e0i; r\u00fat ng\u1eafn c\u00f2n t\u1ed1i \u0111a 50 k\u00fd t\u1ef1"

    invoke-virtual {p3, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 893
    invoke-virtual {p3}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 884
    :catch_2
    const-string p0, "Nh\u1eadp s\u1ed1 ti\u1ec1n h\u1ee3p l\u1ec7 l\u1edbn h\u01a1n 0"

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 885
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method static synthetic lambda$showDonateQr$7(Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 917
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method static synthetic lambda$showDonateQr$8(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 922
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showDonateQr$9(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 5

    .line 928
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    .line 929
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroidx/core/graphics/Insets;->bottom:I

    .line 930
    iget v2, v0, Landroidx/core/graphics/Insets;->left:I

    iget v3, v0, Landroidx/core/graphics/Insets;->top:I

    iget v4, v0, Landroidx/core/graphics/Insets;->right:I

    iget v0, v0, Landroidx/core/graphics/Insets;->bottom:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v2, v3, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method private synthetic lambda$showEditBookmark$0(Landroid/widget/EditText;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 1

    .line 1195
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Lcom/otonoj1301/ytcar/core/NavigationRules;->bookmarkAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    if-nez p5, :cond_0

    .line 1196
    sget p2, Lcom/otonoj1301/ytcar/R$string;->bookmark_invalid:I

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 1197
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3, p5}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1198
    sget p2, Lcom/otonoj1301/ytcar/R$string;->bookmark_duplicate:I

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 1201
    :cond_1
    invoke-virtual {p4}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1202
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    return-void
.end method

.method private synthetic lambda$showTermsIfNeeded$0(Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 1

    .line 302
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 303
    :cond_0
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const v0, 0x106000d

    invoke-virtual {p2, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 304
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 305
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

    .line 306
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 305
    invoke-virtual {p1, p2, p0}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method static synthetic lambda$showTermsIfNeeded$1(Landroid/widget/Button;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 310
    invoke-virtual {p0, p2}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private synthetic lambda$showTermsIfNeeded$2(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 312
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/TermsAcceptance;->accept(Landroid/content/Context;)V

    .line 313
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$showTermsIfNeeded$3(Landroid/view/View;)V
    .locals 0

    .line 315
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->finishAndRemoveTask()V

    return-void
.end method

.method private synthetic lambda$showUpdateReady$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1033
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    invoke-interface {p0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->completeUpdate()Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private synthetic lambda$showUpdateReady$1(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 1035
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateReadyDialogShown:Z

    return-void
.end method

.method private synthetic lambda$updateTabIndicator$0()V
    .locals 7

    .line 621
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_tab_items:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 622
    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    .line 625
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_home_tab:I

    goto :goto_0

    .line 624
    :cond_0
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_settings_tab:I

    goto :goto_0

    .line 623
    :cond_1
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_screen_tab:I

    .line 622
    :goto_0
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 627
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 628
    :cond_2
    sget v3, Lcom/otonoj1301/ytcar/R$id;->phone_tab_indicator:I

    invoke-virtual {p0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 629
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 630
    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v6

    if-eq v5, v6, :cond_3

    .line 631
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 632
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    :cond_3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v0

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 635
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 636
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->tabIndicatorReady:Z

    if-eqz v1, :cond_4

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 637
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0xdc

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 638
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 640
    :cond_4
    invoke-virtual {v3, v0}, Landroid/view/View;->setX(F)V

    .line 642
    :goto_1
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/MainActivity;->tabIndicatorReady:Z

    return-void
.end method

.method private synthetic lambda$verifyCurrentActivation$0(Lcom/otonoj1301/ytcar/account/AccountStore;Lcom/otonoj1301/ytcar/account/AccountStore$Session;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 2

    const/4 v0, 0x0

    .line 1295
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->activationCheckInProgress:Z

    .line 1296
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1297
    :cond_0
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object v0

    sget-object v1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->AUTHORIZED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    if-ne v0, v1, :cond_1

    .line 1298
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/AccountStore$Session;->email()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lcom/otonoj1301/ytcar/account/DeviceIdentity;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 1299
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->remainingActivations()I

    move-result p3

    .line 1298
    invoke-virtual {p1, p2, p0, p3}, Lcom/otonoj1301/ytcar/account/AccountStore;->saveActivation(Ljava/lang/String;Ljava/lang/String;I)Z

    return-void

    .line 1302
    :cond_1
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object p2

    sget-object v0, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ACCOUNT_NOT_FOUND:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    if-eq p2, v0, :cond_2

    .line 1303
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object p2

    sget-object v0, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->REJECTED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    if-eq p2, v0, :cond_2

    .line 1304
    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object p2

    sget-object v0, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->LIMIT_REACHED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    if-ne p2, v0, :cond_3

    :cond_2
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/account/AccountStore;->invalidate()V

    .line 1305
    :cond_3
    sget-object p1, Lcom/otonoj1301/ytcar/MainActivity$7;->$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status:[I

    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;->status()Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    move-result-object p2

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_5

    const/4 p3, 0x2

    if-eq p1, p3, :cond_4

    const/4 p3, 0x3

    if-eq p1, p3, :cond_4

    .line 1308
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_network_error:I

    goto :goto_0

    .line 1307
    :cond_4
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_not_found:I

    goto :goto_0

    .line 1306
    :cond_5
    sget p1, Lcom/otonoj1301/ytcar/R$string;->account_activation_limit_reached:I

    .line 1310
    :goto_0
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1311
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/otonoj1301/ytcar/AccountActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const p2, 0x10008000

    .line 1312
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 1313
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 1314
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->finish()V

    :cond_6
    :goto_1
    return-void
.end method

.method private leaveScreen()V
    .locals 2

    .line 366
    iget v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-nez v0, :cond_0

    goto :goto_0

    .line 367
    :cond_0
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->leaveFullView()V

    .line 368
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pause()V

    .line 369
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreenPreview()V

    :cond_1
    :goto_0
    return-void
.end method

.method private logout()V
    .locals 1

    .line 772
    new-instance v0, Lcom/otonoj1301/ytcar/account/AccountStore;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/account/AccountStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/AccountStore;->signOut()V

    .line 774
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showHome()V

    return-void
.end method

.method private onBookmarkDrag(Landroid/view/View;Ljava/lang/String;Landroid/view/DragEvent;)Z
    .locals 5

    .line 1207
    invoke-virtual {p3}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    check-cast v0, Ljava/lang/String;

    .line 1208
    invoke-virtual {p3}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v1, v3, :cond_6

    const/4 v3, 0x3

    if-eq v1, v3, :cond_3

    const/4 p0, 0x4

    if-eq v1, p0, :cond_2

    const/4 p0, 0x5

    if-eq v1, p0, :cond_0

    const/4 p0, 0x6

    if-eq v1, p0, :cond_2

    return v4

    .line 1212
    :cond_0
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const p0, 0x3f0ccccd    # 0.55f

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    return v4

    :cond_2
    const/high16 p0, 0x3f800000    # 1.0f

    .line 1229
    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    return v4

    .line 1224
    :cond_3
    invoke-virtual {p3}, Landroid/view/DragEvent;->getY()F

    move-result p3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    cmpl-float p1, p3, p1

    if-ltz p1, :cond_4

    move v2, v4

    .line 1225
    :cond_4
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {p1, v0, p2, v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->move(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    :cond_5
    return v4

    .line 1215
    :cond_6
    sget p2, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    .line 1216
    new-array v0, v3, [I

    new-array v1, v3, [I

    .line 1217
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1218
    invoke-virtual {p2, v1}, Landroid/widget/ScrollView;->getLocationOnScreen([I)V

    .line 1219
    aget p1, v0, v4

    invoke-virtual {p3}, Landroid/view/DragEvent;->getY()F

    move-result p3

    float-to-int p3, p3

    add-int/2addr p1, p3

    .line 1220
    aget p3, v1, v4

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    add-int/2addr p3, v0

    const/16 v0, 0x38

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v3

    sub-int/2addr p3, v3

    const/16 v3, 0x12

    if-le p1, p3, :cond_7

    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result p0

    invoke-virtual {p2, v2, p0}, Landroid/widget/ScrollView;->scrollBy(II)V

    goto :goto_0

    .line 1221
    :cond_7
    aget p3, v1, v4

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v0

    add-int/2addr p3, v0

    if-ge p1, p3, :cond_8

    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result p0

    neg-int p0, p0

    invoke-virtual {p2, v2, p0}, Landroid/widget/ScrollView;->scrollBy(II)V

    :cond_8
    :goto_0
    return v4

    :cond_9
    return v2
.end method

.method private openExternal(Ljava/lang/String;)V
    .locals 2

    .line 784
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openLiveScreen()V
    .locals 3

    .line 536
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    const/4 v0, -0x1

    .line 537
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->setRequestedOrientation(I)V

    .line 538
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_top_bar:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 539
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 540
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_player_container:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 541
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "resume_live_player"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 542
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->isFullView()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->onFullViewChanged(Z)V

    .line 543
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->resumed:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resume()V

    :cond_0
    return-void
.end method

.method private openPermissionSettings()V
    .locals 4

    .line 733
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MANAGE_APP_PERMISSIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.extra.PACKAGE_NAME"

    .line 734
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 736
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 738
    :catch_0
    new-instance v0, Landroid/content/Intent;

    .line 739
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 738
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openService(Ljava/lang/String;)V
    .locals 0

    .line 556
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->openLiveScreen()V

    .line 557
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method private redirectForAccessIfNeeded()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private removeFirstQrImage()V
    .locals 3

    .line 414
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->firstQrImage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 417
    :try_start_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentResolver;->releasePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 421
    invoke-static {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->setFirstQrImage(Landroid/content/Context;Ljava/lang/String;)V

    .line 422
    new-instance v0, Landroid/app/backup/BackupManager;

    invoke-direct {v0, p0}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/backup/BackupManager;->dataChanged()V

    .line 423
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateFirstQrImageSetting()V

    return-void
.end method

.method private renderBookmarks()V
    .locals 16

    move-object/from16 v0, p0

    .line 1055
    iget-object v1, v0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->refreshBookmarks()V

    .line 1056
    :cond_0
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_list:I

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1057
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1058
    iget-object v2, v0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v2

    .line 1059
    invoke-direct {v0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->renderQuickAccess(Ljava/util/List;)V

    .line 1060
    sget v3, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_restore:I

    invoke-virtual {v0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 1061
    iget-object v4, v0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->hasDefaultBookmarks()Z

    move-result v4

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    move v4, v6

    .line 1060
    :goto_0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1062
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_2

    .line 1063
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1064
    sget v3, Lcom/otonoj1301/ytcar/R$string;->phone_bookmarks_empty:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 1065
    sget v3, Lcom/otonoj1301/ytcar/R$color;->phone_muted:I

    invoke-static {v0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0xc

    .line 1066
    invoke-direct {v0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v4}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {v2, v6, v3, v6, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1067
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 1070
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    .line 1071
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1072
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 1073
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v9, 0xa

    .line 1074
    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v5}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v4}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v7, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1075
    sget v10, Lcom/otonoj1301/ytcar/R$drawable;->phone_card_background:I

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 1076
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1077
    invoke-direct {v0, v5}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v13

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1078
    new-instance v13, Landroid/widget/ImageView;

    invoke-direct {v13, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1079
    sget v14, Lcom/otonoj1301/ytcar/R$drawable;->phone_ic_bookmark_globe:I

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1080
    sget-object v14, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1081
    sget v14, Lcom/otonoj1301/ytcar/R$string;->bookmark_favicon:I

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v15

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v0, v14, v15}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1082
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x24

    invoke-direct {v0, v15}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v15}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v14, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1083
    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v4

    iput v4, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1084
    invoke-virtual {v7, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1085
    iget-object v4, v0, Lcom/otonoj1301/ytcar/MainActivity;->faviconLoader:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9, v13}, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;->load(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 1086
    new-instance v4, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v4, v0, v3}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {v13, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1087
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 1088
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1089
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1090
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget v13, Lcom/otonoj1301/ytcar/R$string;->bookmark_open:I

    invoke-virtual {v0, v13}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ": "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1091
    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v8, v0, v3}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda47;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1092
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1093
    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1094
    sget v14, Lcom/otonoj1301/ytcar/R$color;->phone_text:I

    invoke-static {v0, v14}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41700000    # 15.0f

    .line 1095
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v14, 0x0

    .line 1096
    invoke-virtual {v8, v14, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1097
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1098
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1099
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1100
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1101
    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1102
    sget v14, Lcom/otonoj1301/ytcar/R$color;->phone_muted:I

    invoke-static {v0, v14}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41300000    # 11.0f

    .line 1103
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1104
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1105
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1106
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x40

    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1108
    new-instance v4, Landroid/widget/ImageButton;

    invoke-direct {v4, v0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1109
    sget v8, Lcom/otonoj1301/ytcar/R$drawable;->phone_ic_edit:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1110
    sget v8, Lcom/otonoj1301/ytcar/R$drawable;->phone_bookmark_icon_touch:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 1111
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget v11, Lcom/otonoj1301/ytcar/R$string;->bookmark_edit:I

    invoke-virtual {v0, v11}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1112
    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v8, v0, v3}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1113
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x28

    invoke-direct {v0, v11}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v8, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1114
    new-instance v4, Landroid/widget/ImageButton;

    invoke-direct {v4, v0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1115
    sget v8, Lcom/otonoj1301/ytcar/R$drawable;->phone_ic_drag_handle:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1116
    sget v8, Lcom/otonoj1301/ytcar/R$drawable;->phone_bookmark_icon_touch:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 1117
    sget v8, Lcom/otonoj1301/ytcar/R$string;->bookmark_drag:I

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v0, v8, v11}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1118
    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v8, v0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda49;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1119
    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v8, v3, v7}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda50;-><init>(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/LinearLayout;)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1126
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x30

    invoke-direct {v0, v11}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v8, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1127
    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1128
    new-instance v4, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v4, v0, v7, v3}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda51;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    .line 1129
    new-instance v4, Landroid/widget/ImageButton;

    invoke-direct {v4, v0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1130
    sget v8, Lcom/otonoj1301/ytcar/R$drawable;->phone_ic_delete:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1131
    sget v8, Lcom/otonoj1301/ytcar/R$drawable;->phone_bookmark_icon_touch:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 1132
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget v12, Lcom/otonoj1301/ytcar/R$string;->delete_bookmark:I

    invoke-virtual {v0, v12}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1133
    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v8, v0, v3}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda52;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1134
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v3, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1135
    invoke-virtual {v7, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1136
    invoke-virtual {v1, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x4

    goto/16 :goto_1

    :cond_3
    return-void
.end method

.method private renderQuickAccess(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;",
            ">;)V"
        }
    .end annotation

    .line 1141
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_service_vtvgo:I

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_quick_1_icon:I

    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_quick_1_label:I

    .line 1142
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_0

    const/4 v3, 0x0

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    goto :goto_0

    :cond_0
    move-object v3, v4

    .line 1141
    :goto_0
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/otonoj1301/ytcar/MainActivity;->bindQuickAccess(IIILcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    .line 1143
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_service_tv360:I

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_quick_2_icon:I

    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_quick_2_label:I

    .line 1144
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x1

    if-le v3, v5, :cond_1

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    .line 1143
    :cond_1
    invoke-direct {p0, v0, v1, v2, v4}, Lcom/otonoj1301/ytcar/MainActivity;->bindQuickAccess(IIILcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    return-void
.end method

.method private requestInitialPermissions()V
    .locals 5

    const-string v0, "ytcar_mod_init"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "perms_prompted"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_2

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x385

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_3
    return-void
.end method

.method private requestPhoneVoicePermission()V
    .locals 1

    .line 725
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->requestVoicePermission(Ljava/lang/Runnable;)V

    return-void
.end method

.method private restoreBookmarkScroll()V
    .locals 3

    .line 663
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkScrollCaptured:Z

    if-nez v0, :cond_0

    return-void

    .line 664
    :cond_0
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 665
    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkScrollBeforeKeyboard:I

    const/4 v2, 0x0

    .line 666
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarkScrollCaptured:Z

    .line 667
    new-instance p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda61;-><init>(Landroid/widget/ScrollView;I)V

    invoke-virtual {v0, p0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private restoreDefaultBookmarks()V
    .locals 2

    .line 1165
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->restoreDefaults()V

    .line 1166
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    .line 1167
    sget v0, Lcom/otonoj1301/ytcar/R$string;->bookmark_defaults_restored:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private saveDonationToGallery(Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 2

    .line 945
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveInProgress:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 946
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->donationSaveInProgress:Z

    const/4 v0, 0x0

    .line 947
    invoke-virtual {p2, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 948
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/graphics/Bitmap;Landroid/view/View;)V

    const-string p0, "donation-image-save"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 964
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private selectTab(IIIZ)V
    .locals 0

    .line 602
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/view/View;->setSelected(Z)V

    if-eqz p4, :cond_0

    .line 603
    sget p1, Lcom/otonoj1301/ytcar/R$color;->phone_accent:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/otonoj1301/ytcar/R$color;->phone_muted:I

    :goto_0
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    .line 604
    invoke-virtual {p0, p3}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 605
    invoke-virtual {p0, p2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    .line 606
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 607
    invoke-virtual {p2}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz p4, :cond_1

    const p1, 0x3f8a3d71    # 1.08f

    goto :goto_1

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 609
    :goto_1
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->tabIndicatorReady:Z

    if-eqz p0, :cond_2

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 610
    invoke-virtual {p2}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xbe

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 611
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 613
    :cond_2
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 614
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setScaleY(F)V

    return-void
.end method

.method private setPermissionStatus(Landroid/widget/TextView;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 720
    sget v0, Lcom/otonoj1301/ytcar/R$string;->permission_granted:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/otonoj1301/ytcar/R$string;->permission_not_granted:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    if-eqz p2, :cond_1

    .line 721
    sget p2, Lcom/otonoj1301/ytcar/R$color;->phone_success:I

    goto :goto_1

    :cond_1
    sget p2, Lcom/otonoj1301/ytcar/R$color;->warning:I

    :goto_1
    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private setUpdateButtonLabel()V
    .locals 6

    .line 320
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_check_update:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 321
    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->phone_ic_refresh:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/16 v2, 0x12

    .line 323
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v3, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 324
    new-instance v2, Landroid/text/SpannableStringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\ufffc  "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v5, Lcom/otonoj1301/ytcar/R$string;->phone_update_check_status:I

    .line 325
    invoke-virtual {p0, v5}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 326
    new-instance v3, Landroid/text/style/ImageSpan;

    invoke-direct {v3, v1, v4}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    const/4 v1, 0x1

    const/16 v5, 0x21

    invoke-virtual {v2, v3, v4, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 328
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 329
    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_update_check_status:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setVersionInfo()V
    .locals 5

    .line 334
    :try_start_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 335
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_version:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v2, Lcom/otonoj1301/ytcar/R$string;->phone_version_format:I

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 336
    invoke-virtual {p0, v2, v3}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 335
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_build_number:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v2, Lcom/otonoj1301/ytcar/R$string;->phone_build_format:I

    .line 338
    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 337
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 340
    :catch_0
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_version:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    sget v0, Lcom/otonoj1301/ytcar/R$string;->app_name:I

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method private showDonateQr()V
    .locals 14

    const/4 v0, 0x0

    .line 788
    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->pendingDonationImage:Landroid/graphics/Bitmap;

    .line 789
    new-instance v1, Landroid/view/ContextThemeWrapper;

    sget v2, Lcom/otonoj1301/ytcar/R$style;->Theme_YTCar_Donate:I

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 791
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/otonoj1301/ytcar/R$layout;->dialog_donation:I

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 792
    sget v0, Lcom/otonoj1301/ytcar/R$id;->donation_scroll:I

    invoke-virtual {v6, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/widget/ScrollView;

    .line 793
    sget v0, Lcom/otonoj1301/ytcar/R$id;->donation_amount:I

    invoke-virtual {v6, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/EditText;

    .line 794
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$5;

    invoke-direct {v0, p0, v5}, Lcom/otonoj1301/ytcar/MainActivity$5;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/EditText;)V

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 829
    sget v0, Lcom/otonoj1301/ytcar/R$id;->donation_name:I

    invoke-virtual {v6, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 830
    sget v1, Lcom/otonoj1301/ytcar/R$id;->donation_message:I

    invoke-virtual {v6, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/EditText;

    .line 831
    sget v1, Lcom/otonoj1301/ytcar/R$id;->donation_result:I

    invoke-virtual {v6, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 832
    sget v1, Lcom/otonoj1301/ytcar/R$id;->donation_qr:I

    invoke-virtual {v6, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 833
    sget v2, Lcom/otonoj1301/ytcar/R$id;->donation_summary:I

    invoke-virtual {v6, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 834
    sget v3, Lcom/otonoj1301/ytcar/R$id;->donation_note_summary:I

    invoke-virtual {v6, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Landroid/widget/TextView;

    .line 835
    sget v3, Lcom/otonoj1301/ytcar/R$id;->donation_20k:I

    invoke-virtual {v6, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/widget/Button;

    .line 836
    sget v3, Lcom/otonoj1301/ytcar/R$id;->donation_50k:I

    invoke-virtual {v6, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Landroid/widget/Button;

    .line 837
    sget v3, Lcom/otonoj1301/ytcar/R$id;->donation_100k:I

    invoke-virtual {v6, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const/4 v4, 0x1

    .line 838
    invoke-virtual {v9, v4}, Landroid/widget/Button;->setSelected(Z)V

    .line 839
    sget v4, Lcom/otonoj1301/ytcar/R$id;->donation_copy_account:I

    invoke-virtual {v6, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v8, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 841
    sget v4, Lcom/otonoj1301/ytcar/R$id;->donation_20k:I

    invoke-virtual {v6, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v8, v5}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda38;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 842
    sget v4, Lcom/otonoj1301/ytcar/R$id;->donation_50k:I

    invoke-virtual {v6, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v8, v5}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda39;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 843
    sget v4, Lcom/otonoj1301/ytcar/R$id;->donation_100k:I

    invoke-virtual {v6, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v8, v5}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda40;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 844
    sget v4, Lcom/otonoj1301/ytcar/R$id;->donation_save:I

    invoke-virtual {v6, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    new-instance v8, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v8, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v8, v5

    move-object v5, v11

    move-object v11, v3

    .line 856
    new-instance v3, Lcom/otonoj1301/ytcar/MainActivity$6;

    move-object v4, p0

    invoke-direct/range {v3 .. v11}, Lcom/otonoj1301/ytcar/MainActivity$6;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/view/View;Landroid/view/View;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    .line 875
    invoke-virtual {v8, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 876
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 877
    invoke-virtual {v7, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 878
    sget p0, Lcom/otonoj1301/ytcar/R$id;->donation_generate:I

    invoke-virtual {v6, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance v3, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda42;

    move-object v9, v2

    move-object v11, v5

    move-object v5, v8

    move-object v10, v12

    move-object v8, v1

    move-object v12, v6

    move-object v6, v0

    invoke-direct/range {v3 .. v13}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Landroid/widget/ScrollView;)V

    move-object v6, v12

    invoke-virtual {p0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 919
    new-instance p0, Landroidx/appcompat/app/AlertDialog$Builder;

    sget v0, Lcom/otonoj1301/ytcar/R$style;->Theme_YTCar_Donate:I

    invoke-direct {p0, v4, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 920
    invoke-virtual {p0, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 921
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    .line 922
    sget v0, Lcom/otonoj1301/ytcar/R$id;->donation_close:I

    invoke-virtual {v6, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda43;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 923
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 924
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 926
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    .line 927
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda45;-><init>()V

    invoke-static {v6, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 933
    invoke-static {v6}, Landroidx/core/view/ViewCompat;->requestApplyInsets(Landroid/view/View;)V

    .line 934
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x13

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    return-void
.end method

.method private showEditBookmark(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V
    .locals 12

    .line 1171
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1172
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    .line 1173
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1174
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1175
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_edit_title:I

    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setId(I)V

    .line 1176
    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1177
    sget v2, Lcom/otonoj1301/ytcar/R$string;->bookmark_title_hint:I

    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setHint(I)V

    .line 1178
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1179
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1181
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_edit_address:I

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setId(I)V

    .line 1182
    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v1, 0x11

    .line 1183
    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1185
    sget v1, Lcom/otonoj1301/ytcar/R$string;->bookmark_address_hint:I

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setHint(I)V

    .line 1186
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1187
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1188
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/otonoj1301/ytcar/R$string;->bookmark_edit:I

    .line 1189
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1190
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->close:I

    const/4 v2, 0x0

    .line 1191
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->bookmark_update:I

    .line 1192
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1193
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v11

    .line 1194
    invoke-virtual {v11, v3}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v6, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda66;

    move-object v7, p0

    move-object v9, p1

    invoke-direct/range {v6 .. v11}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda66;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroid/widget/EditText;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showHome()V
    .locals 1

    .line 373
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->leaveScreen()V

    const/4 v0, 0x0

    .line 374
    iput v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    .line 375
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_home_panel:I

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->showOnly(I)V

    .line 376
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateTabs()V

    return-void
.end method

.method private showOnly(I)V
    .locals 10

    .line 561
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_home_panel:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_screen_panel:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_settings_panel:I

    .line 562
    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Landroid/view/View;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v3, v1

    move v4, v2

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_2

    .line 566
    aget-object v5, v0, v4

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_0

    move v3, v4

    .line 567
    :cond_0
    aget-object v5, v0, v4

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v5

    if-ne v5, p1, :cond_1

    move v1, v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-gez v1, :cond_3

    goto :goto_4

    :cond_3
    move v4, v2

    :goto_1
    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    if-ge v4, v5, :cond_5

    .line 570
    aget-object v8, v0, v4

    .line 571
    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 572
    invoke-virtual {v8, v7}, Landroid/view/View;->setAlpha(F)V

    .line 573
    invoke-virtual {v8, v6}, Landroid/view/View;->setTranslationX(F)V

    .line 574
    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v6

    if-ne v6, p1, :cond_4

    move v6, v2

    goto :goto_2

    :cond_4
    const/16 v6, 0x8

    :goto_2
    invoke-virtual {v8, v6}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    if-ltz v3, :cond_8

    if-eq v3, v1, :cond_8

    .line 576
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_4

    .line 577
    :cond_6
    aget-object p1, v0, v1

    const v0, 0x3f266666    # 0.65f

    .line 578
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    if-le v1, v3, :cond_7

    const/16 v0, 0x10

    goto :goto_3

    :cond_7
    const/16 v0, -0x10

    .line 579
    :goto_3
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->dp(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    .line 580
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v7}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xbe

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 581
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_8
    :goto_4
    return-void
.end method

.method private showScreen()V
    .locals 4

    .line 522
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-nez v0, :cond_0

    .line 523
    new-instance v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;-><init>(Lcom/otonoj1301/ytcar/ui/UiHost;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    .line 524
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_player_container:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->view()Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateFirstQrImageSetting()V

    .line 528
    iget v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    return-void

    .line 529
    :cond_1
    iput v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    .line 530
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_panel:I

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->showOnly(I)V

    .line 531
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateTabs()V

    .line 532
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    return-void
.end method

.method private showScreenPreview()V
    .locals 3

    const/4 v0, 0x0

    .line 547
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "resume_live_player"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 548
    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pause()V

    :cond_0
    const/4 v1, -0x1

    .line 549
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->setRequestedOrientation(I)V

    .line 550
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_top_bar:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 551
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_player_container:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 552
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private showSettings()V
    .locals 3

    .line 380
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->leaveScreen()V

    const/4 v0, 0x2

    .line 381
    iput v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    .line 382
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_settings_panel:I

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->showOnly(I)V

    .line 383
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateTabs()V

    .line 384
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updatePermissions()V

    .line 385
    sget v0, Lcom/otonoj1301/ytcar/R$id;->video_quality:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 386
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->videoQualityIndex(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    .line 385
    invoke-virtual {v0, v1, v2}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 387
    return-void
.end method

.method private showTermsIfNeeded()V
    .locals 5

    .line 296
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/TermsAcceptance;->accepted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 297
    :cond_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$layout;->dialog_terms:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 298
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    const/4 v2, 0x0

    .line 299
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    .line 300
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 301
    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda62;

    invoke-direct {v2, p0, v1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda62;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 308
    sget v2, Lcom/otonoj1301/ytcar/R$id;->terms_agreement:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 309
    sget v3, Lcom/otonoj1301/ytcar/R$id;->terms_accept:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 310
    new-instance v4, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {v4, v3}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda63;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 311
    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {v2, p0, v1}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda64;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    sget v2, Lcom/otonoj1301/ytcar/R$id;->terms_decline:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v2, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda65;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method private showUpdateReady()V
    .locals 3

    .line 1027
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateReadyDialogShown:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1028
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateReadyDialogShown:Z

    .line 1029
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/otonoj1301/ytcar/R$string;->update_ready_title:I

    .line 1030
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->update_ready_message:I

    .line 1031
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->update_restart:I

    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    .line 1032
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->update_later:I

    const/4 v2, 0x0

    .line 1034
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    .line 1035
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1036
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private startUpdate(Lcom/google/android/play/core/appupdate/AppUpdateInfo;I)V
    .locals 4

    .line 1011
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateFlowStarted:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1012
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateFlowStarted:Z

    const/4 v1, 0x0

    .line 1014
    :try_start_0
    iget-object v2, p0, Lcom/otonoj1301/ytcar/MainActivity;->appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    iget-object v3, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 1015
    invoke-static {p2}, Lcom/google/android/play/core/appupdate/AppUpdateOptions;->newBuilder(I)Lcom/google/android/play/core/appupdate/AppUpdateOptions$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/google/android/play/core/appupdate/AppUpdateOptions$Builder;->build()Lcom/google/android/play/core/appupdate/AppUpdateOptions;

    move-result-object p2

    .line 1014
    invoke-interface {v2, p1, v3, p2}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->startUpdateFlowForResult(Lcom/google/android/play/core/appupdate/AppUpdateInfo;Landroidx/activity/result/ActivityResultLauncher;Lcom/google/android/play/core/appupdate/AppUpdateOptions;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1016
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateFlowStarted:Z

    .line 1017
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget p2, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    .line 1020
    :catch_0
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateFlowStarted:Z

    .line 1021
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_update_status:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget p2, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 1022
    sget p1, Lcom/otonoj1301/ytcar/R$string;->update_unavailable:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private updateFirstQrImageSetting()V
    .locals 6

    .line 391
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->firstQrImage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 392
    sget v1, Lcom/otonoj1301/ytcar/R$id;->first_qr_image_preview:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 393
    sget v2, Lcom/otonoj1301/ytcar/R$id;->first_qr_image_placeholder:I

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 394
    sget v3, Lcom/otonoj1301/ytcar/R$id;->first_qr_image_remove:I

    invoke-virtual {p0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/4 v3, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-nez v0, :cond_0

    .line 396
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 397
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 398
    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 399
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 403
    :cond_0
    :try_start_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 405
    :catch_0
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 407
    :goto_0
    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v5

    :goto_1
    if-eqz v0, :cond_2

    move v3, v5

    goto :goto_2

    :cond_2
    move v3, v4

    .line 408
    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move v4, v5

    .line 409
    :goto_3
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 410
    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private updateGreeting()V
    .locals 2

    .line 345
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 346
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_header_subtitle:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PhoneGreeting;->forHour(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method private updatePermissions()V
    .locals 9

    .line 675
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v0

    .line 676
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_microphone_status:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lcom/otonoj1301/ytcar/MainActivity;->setPermissionStatus(Landroid/widget/TextView;Z)V

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 679
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_notification_status:I

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 680
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-ge v3, v4, :cond_0

    .line 681
    sget v3, Lcom/otonoj1301/ytcar/R$string;->permission_not_required_short:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 682
    sget v3, Lcom/otonoj1301/ytcar/R$color;->phone_success:I

    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 684
    :cond_0
    const-string v3, "android.permission.POST_NOTIFICATIONS"

    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v3

    .line 685
    invoke-direct {p0, v2, v3}, Lcom/otonoj1301/ytcar/MainActivity;->setPermissionStatus(Landroid/widget/TextView;Z)V

    if-nez v3, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 689
    :cond_1
    :goto_0
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_permissions_summary:I

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-nez v0, :cond_2

    .line 691
    sget v3, Lcom/otonoj1301/ytcar/R$string;->phone_permissions_all_granted:I

    invoke-virtual {p0, v3}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 692
    :cond_2
    sget v3, Lcom/otonoj1301/ytcar/R$string;->phone_permissions_missing_count:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 690
    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v0, :cond_3

    .line 694
    sget v0, Lcom/otonoj1301/ytcar/R$color;->phone_success:I

    goto :goto_2

    :cond_3
    sget v0, Lcom/otonoj1301/ytcar/R$color;->warning:I

    .line 693
    :goto_2
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 696
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_internet_status:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "android.permission.INTERNET"

    .line 697
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v2

    .line 696
    invoke-direct {p0, v0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->setPermissionStatus(Landroid/widget/TextView;Z)V

    .line 698
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_network_status:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "android.permission.ACCESS_NETWORK_STATE"

    .line 699
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v2

    .line 698
    invoke-direct {p0, v0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->setPermissionStatus(Landroid/widget/TextView;Z)V

    .line 700
    const-string v0, "android.permission.FOREGROUND_SERVICE"

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v0, v3, :cond_5

    const-string v0, "android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"

    .line 702
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    move v1, v2

    .line 703
    :cond_5
    :goto_3
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_media_status:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->setPermissionStatus(Landroid/widget/TextView;Z)V

    .line 704
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_wake_status:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "android.permission.WAKE_LOCK"

    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->setPermissionStatus(Landroid/widget/TextView;Z)V

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_permissions_open_description:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 706
    sget v3, Lcom/otonoj1301/ytcar/R$id;->phone_microphone_status:I

    sget v4, Lcom/otonoj1301/ytcar/R$id;->phone_notification_status:I

    sget v5, Lcom/otonoj1301/ytcar/R$id;->phone_internet_status:I

    sget v6, Lcom/otonoj1301/ytcar/R$id;->phone_network_status:I

    sget v7, Lcom/otonoj1301/ytcar/R$id;->phone_media_status:I

    sget v8, Lcom/otonoj1301/ytcar/R$id;->phone_wake_status:I

    filled-new-array/range {v3 .. v8}, [I

    move-result-object v1

    .line 709
    sget v3, Lcom/otonoj1301/ytcar/R$string;->permission_microphone:I

    sget v4, Lcom/otonoj1301/ytcar/R$string;->permission_notifications:I

    sget v5, Lcom/otonoj1301/ytcar/R$string;->permission_internet:I

    sget v6, Lcom/otonoj1301/ytcar/R$string;->permission_network:I

    sget v7, Lcom/otonoj1301/ytcar/R$string;->permission_media:I

    sget v8, Lcom/otonoj1301/ytcar/R$string;->permission_wake:I

    filled-new-array/range {v3 .. v8}, [I

    move-result-object v3

    :goto_4
    const/4 v4, 0x6

    if-ge v2, v4, :cond_6

    .line 713
    const-string v4, ". "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, v3, v2

    invoke-virtual {p0, v4}, Lcom/otonoj1301/ytcar/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, v1, v2

    .line 714
    invoke-virtual {p0, v4}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 716
    :cond_6
    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_app_settings:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateTabIndicator()V
    .locals 2

    .line 619
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_tabs:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 620
    new-instance v1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda53;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private updateTabs()V
    .locals 7

    .line 585
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_home_tab:I

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_home_tab_icon:I

    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_home_tab_label:I

    iget v3, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/otonoj1301/ytcar/MainActivity;->selectTab(IIIZ)V

    .line 587
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_screen_tab:I

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_screen_tab_icon:I

    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_screen_tab_label:I

    iget v3, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    if-ne v3, v4, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, v5

    :goto_1
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/otonoj1301/ytcar/MainActivity;->selectTab(IIIZ)V

    .line 589
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_settings_tab:I

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_settings_tab_icon:I

    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_settings_tab_label:I

    iget v3, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v6, 0x2

    if-ne v3, v6, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    move v3, v5

    :goto_2
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/otonoj1301/ytcar/MainActivity;->selectTab(IIIZ)V

    .line 591
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateTabIndicator()V

    .line 592
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_page_title:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    if-eq v1, v4, :cond_4

    if-eq v1, v6, :cond_3

    .line 595
    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_home:I

    goto :goto_3

    .line 594
    :cond_3
    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_settings:I

    goto :goto_3

    .line 593
    :cond_4
    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_screen:I

    .line 592
    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 597
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_header_subtitle:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/16 v2, 0x8

    if-nez v1, :cond_5

    move v1, v5

    goto :goto_4

    :cond_5
    move v1, v2

    :goto_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 598
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_notifications_shortcut:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget p0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    if-nez p0, :cond_6

    goto :goto_5

    :cond_6
    move v5, v2

    :goto_5
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private verifyCurrentActivation()V
    .locals 0

    return-void
.end method


# virtual methods
.method public context()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method public createEditor()Landroid/widget/EditText;
    .locals 1

    .line 1335
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 1253
    iget v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->handleMediaKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 1254
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public isCar()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateTabIndicator()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 168
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 169
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->redirectForAccessIfNeeded()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 170
    :cond_0
    sget p1, Lcom/otonoj1301/ytcar/R$layout;->phone_home:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->setContentView(I)V

    .line 171
    new-instance p1, Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    .line 172
    new-instance p1, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->faviconLoader:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    .line 173
    invoke-static {p0}, Lcom/google/android/play/core/appupdate/AppUpdateManagerFactory;->create(Landroid/content/Context;)Lcom/google/android/play/core/appupdate/AppUpdateManager;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    .line 175
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateStateListener:Lcom/google/android/play/core/install/InstallStateUpdatedListener;

    invoke-interface {p1, v0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->registerListener(Lcom/google/android/play/core/install/InstallStateUpdatedListener;)V

    .line 176
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_root:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 192
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_home_tab:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_screen_tab:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_settings_tab:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_tab_items:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 202
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_add:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_app_settings:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_check_update:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_logout:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda31;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->setUpdateButtonLabel()V

    .line 207
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_tiktok_channel:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_messenger_support:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_donate_coffee:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_open_screen:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_notifications_shortcut:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_launch_player:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    sget p1, Lcom/otonoj1301/ytcar/R$id;->first_qr_image_choose:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    sget p1, Lcom/otonoj1301/ytcar/R$id;->first_qr_image_remove:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    sget p1, Lcom/otonoj1301/ytcar/R$id;->video_quality:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 219
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->videoQualityIndex(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 220
    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$2;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 230
    sget p1, Lcom/otonoj1301/ytcar/R$id;->gesture_settings_open:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->bindSettingsEntry(Landroid/app/Activity;)V

    .line 232
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_service_youtube:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    sget p1, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_restore:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateFirstQrImageSetting()V

    .line 269
    new-instance p1, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    .line 274
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_title:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 275
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_bookmark_address:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 276
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "resume_live_player"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->openLiveScreen()V

    goto :goto_0

    .line 277
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    .line 278
    :goto_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateGreeting()V

    .line 279
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->setVersionInfo()V

    .line 280
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->handlePhoneLaunch(Landroid/content/Intent;)V

    .line 281
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/otonoj1301/ytcar/MainActivity$4;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/otonoj1301/ytcar/MainActivity$4;-><init>(Lcom/otonoj1301/ytcar/MainActivity;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 292
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showTermsIfNeeded()V

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->requestInitialPermissions()V

    const-string v0, "https://m.youtube.com/"

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->openService(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 1326
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->activationClient:Lcom/otonoj1301/ytcar/account/ActivationClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/account/ActivationClient;->close()V

    .line 1327
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->updateStateListener:Lcom/google/android/play/core/install/InstallStateUpdatedListener;

    invoke-interface {v0, v1}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->unregisterListener(Lcom/google/android/play/core/install/InstallStateUpdatedListener;)V

    .line 1328
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroy()V

    .line 1330
    :cond_2
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onFullViewChanged(Z)V
    .locals 5

    .line 1347
    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_player_container:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1348
    :goto_0
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_top_bar:I

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    if-nez p1, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v4, v1

    goto :goto_2

    :cond_2
    :goto_1
    move v4, v3

    :goto_2
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1349
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_tabs:I

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz p1, :cond_3

    move v4, v3

    goto :goto_3

    :cond_3
    move v4, v1

    :goto_3
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1350
    sget v2, Lcom/otonoj1301/ytcar/R$id;->phone_screen_heading:I

    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-nez p1, :cond_4

    if-eqz v0, :cond_5

    :cond_4
    move v1, v3

    :cond_5
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 1241
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 1242
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 1243
    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "com.ltdat.ytcar.SHOW_PLAYER"

    const/4 v1, 0x0

    .line 1244
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.ltdat.ytcar.REQUEST_VOICE_PERMISSION"

    .line 1245
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1246
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "resume_live_player"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->openLiveScreen()V

    return-void

    .line 1247
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->showScreen()V

    return-void

    .line 1249
    :cond_1
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->handlePhoneLaunch(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1319
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->resumed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->clockReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 v0, 0x0

    .line 1320
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->resumed:Z

    .line 1321
    iget v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pause()V

    .line 1322
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 1364
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x15

    if-ne p1, p2, :cond_1

    .line 1366
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->permissionGranted:Ljava/lang/Runnable;

    const/4 v1, 0x0

    .line 1367
    iput-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->permissionGranted:Ljava/lang/Runnable;

    .line 1368
    array-length v1, p3

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget p3, p3, v1

    if-nez p3, :cond_0

    if-eqz v0, :cond_0

    .line 1369
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 1370
    :cond_0
    sget p3, Lcom/otonoj1301/ytcar/R$string;->mic_permission:I

    const/4 v0, 0x1

    invoke-static {p0, p3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    if-ne p1, p2, :cond_2

    .line 1373
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updatePermissions()V

    :cond_2
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 1258
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 1259
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->redirectForAccessIfNeeded()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 1260
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->resumed:Z

    .line 1261
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updateGreeting()V

    .line 1262
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.TIME_TICK"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1263
    const-string v2, "android.intent.action.TIME_SET"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1264
    const-string v2, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1265
    iget-object v2, p0, Lcom/otonoj1301/ytcar/MainActivity;->clockReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2, v1}, Lcom/otonoj1301/ytcar/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1266
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->automaticUpdateChecked:Z

    if-nez v1, :cond_1

    .line 1267
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->automaticUpdateChecked:Z

    const/4 v1, 0x0

    .line 1268
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->checkForUpdate(Z)V

    goto :goto_0

    .line 1270
    :cond_1
    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->appUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    invoke-interface {v1}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->getAppUpdateInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object v1

    new-instance v2, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/MainActivity;)V

    invoke-virtual {v1, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 1276
    :goto_0
    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    if-ne v1, v0, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-eqz v1, :cond_2

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_player_container:I

    .line 1277
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resume()V

    .line 1278
    :cond_2
    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->updatePermissions()V

    .line 1279
    :cond_3
    iget v1, p0, Lcom/otonoj1301/ytcar/MainActivity;->currentPage:I

    if-ne v1, v0, :cond_4

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->renderBookmarks()V

    :cond_4
    :goto_1
    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 1283
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 1284
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/MainActivity;->verifyCurrentActivation()V

    return-void
.end method

.method public requestVoicePermission(Ljava/lang/Runnable;)V
    .locals 2

    .line 1356
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->hasPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1358
    :cond_0
    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity;->permissionGranted:Ljava/lang/Runnable;

    .line 1359
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x15

    invoke-virtual {p0, p1, v0}, Lcom/otonoj1301/ytcar/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method public startInput(Landroid/widget/EditText;)V
    .locals 1

    .line 1337
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 1338
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v0, 0x1

    .line 1339
    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method public stopInput()V
    .locals 2

    .line 1342
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity;->screen:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    if-nez v0, :cond_0

    sget v0, Lcom/otonoj1301/ytcar/R$id;->phone_root:I

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->view()Landroid/view/View;

    move-result-object v0

    .line 1343
    :goto_0
    const-string v1, "input_method"

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 1344
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method public window()Landroid/view/Window;
    .locals 0

    .line 1334
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    return-object p0
.end method
