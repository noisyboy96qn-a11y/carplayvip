.class public interface abstract annotation Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary$NavigationStatus;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/state/NavigationSummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "NavigationStatus"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final NAVIGATING:I = 0x1

.field public static final PAUSING:I = 0x4

.field public static final RESUMING:I = 0x3

.field public static final STOPPED:I = 0x2

.field public static final UNKNOWN:I
