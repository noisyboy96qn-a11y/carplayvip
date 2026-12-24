.class public interface abstract annotation Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent$TurnEventType;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "TurnEventType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final DEPART:I = 0x1

.field public static final DESTINATION:I = 0x13

.field public static final FERRY_BOAT:I = 0x10

.field public static final FERRY_TRAIN:I = 0x11

.field public static final FORK:I = 0x9

.field public static final MERGE:I = 0xa

.field public static final NAME_CHANGE:I = 0x2

.field public static final OFF_RAMP:I = 0x8

.field public static final ON_RAMP:I = 0x7

.field public static final ROUNDABOUT_ENTER:I = 0xb

.field public static final ROUNDABOUT_ENTER_AND_EXIT:I = 0xd

.field public static final ROUNDABOUT_EXIT:I = 0xc

.field public static final SHARP_TURN:I = 0x5

.field public static final SLIGHT_TURN:I = 0x3

.field public static final STRAIGHT:I = 0xe

.field public static final TURN:I = 0x4

.field public static final UNKNOWN:I = 0x0

.field public static final U_TURN:I = 0x6
