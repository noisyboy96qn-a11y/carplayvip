.class public abstract Landroid/support/car/navigation/CarNavigationStatusManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/car/CarManagerBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;,
        Landroid/support/car/navigation/CarNavigationStatusManager$DistanceUnit;,
        Landroid/support/car/navigation/CarNavigationStatusManager$Status;,
        Landroid/support/car/navigation/CarNavigationStatusManager$TurnEvent;,
        Landroid/support/car/navigation/CarNavigationStatusManager$TurnSide;
    }
.end annotation


# static fields
.field public static final DISTANCE_FEET:I = 0x4

.field public static final DISTANCE_KILOMETERS:I = 0x2

.field public static final DISTANCE_METERS:I = 0x1

.field public static final DISTANCE_MILES:I = 0x3

.field public static final DISTANCE_YARDS:I = 0x5

.field public static final EVENT_TYPE_NEXT_MANEUVER_COUNTDOWN:I = 0x2

.field public static final EVENT_TYPE_NEXT_MANEUVER_INFO:I = 0x1

.field public static final EVENT_TYPE_VENDOR_FIRST:I = 0x400

.field public static final STATUS_ACTIVE:I = 0x1

.field public static final STATUS_INACTIVE:I = 0x2

.field public static final STATUS_UNAVAILABLE:I = 0x0

.field public static final TURN_DEPART:I = 0x1

.field public static final TURN_DESTINATION:I = 0x13

.field public static final TURN_FERRY_BOAT:I = 0x10

.field public static final TURN_FERRY_TRAIN:I = 0x11

.field public static final TURN_FORK:I = 0x9

.field public static final TURN_MERGE:I = 0xa

.field public static final TURN_NAME_CHANGE:I = 0x2

.field public static final TURN_OFF_RAMP:I = 0x8

.field public static final TURN_ON_RAMP:I = 0x7

.field public static final TURN_ROUNDABOUT_ENTER:I = 0xb

.field public static final TURN_ROUNDABOUT_ENTER_AND_EXIT:I = 0xd

.field public static final TURN_ROUNDABOUT_EXIT:I = 0xc

.field public static final TURN_SHARP_TURN:I = 0x5

.field public static final TURN_SIDE_LEFT:I = 0x1

.field public static final TURN_SIDE_RIGHT:I = 0x2

.field public static final TURN_SIDE_UNSPECIFIED:I = 0x3

.field public static final TURN_SLIGHT_TURN:I = 0x3

.field public static final TURN_STRAIGHT:I = 0xe

.field public static final TURN_TURN:I = 0x4

.field public static final TURN_UNKNOWN:I = 0x0

.field public static final TURN_U_TURN:I = 0x6


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract addListener(Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract removeListener()V
.end method

.method public abstract sendEvent(ILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract sendNavigationStatus(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract sendNavigationTurnDistanceEvent(IIII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract sendNavigationTurnEvent(ILjava/lang/CharSequence;III)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method

.method public abstract sendNavigationTurnEvent(ILjava/lang/CharSequence;IILandroid/graphics/Bitmap;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation
.end method
