.class public abstract Landroid/support/car/CarAppFocusManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/car/CarManagerBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/CarAppFocusManager$AppFocusRequestResult;,
        Landroid/support/car/CarAppFocusManager$AppFocusType;,
        Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;,
        Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    }
.end annotation


# static fields
.field public static final APP_FOCUS_REQUEST_FAILED:I = 0x0

.field public static final APP_FOCUS_REQUEST_SUCCEEDED:I = 0x1

.field public static final APP_FOCUS_TYPE_MAX:I = 0x2

.field public static final APP_FOCUS_TYPE_NAVIGATION:I = 0x1

.field public static final APP_FOCUS_TYPE_VOICE_COMMAND:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract abandonAppFocus(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V
.end method

.method public abstract abandonAppFocus(Landroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V
.end method

.method public abstract addFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract isOwningFocus(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract removeFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;)V
.end method

.method public abstract removeFocusListener(Landroid/support/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
.end method

.method public abstract requestAppFocus(ILandroid/support/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method
