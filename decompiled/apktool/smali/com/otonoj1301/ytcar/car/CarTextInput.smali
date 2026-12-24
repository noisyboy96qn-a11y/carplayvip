.class public final Lcom/otonoj1301/ytcar/car/CarTextInput;
.super Landroid/support/car/input/CarRestrictedEditText;
.source "CarTextInput.java"

# interfaces
.implements Lcom/google/android/gms/car/input/CarEditable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 10
    invoke-direct {p0, p1, v0}, Landroid/support/car/input/CarRestrictedEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public setCarEditableListener(Lcom/google/android/gms/car/input/CarEditableListener;)V
    .locals 1

    .line 12
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/otonoj1301/ytcar/car/CarTextInput$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/otonoj1301/ytcar/car/CarTextInput$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/gms/car/input/CarEditableListener;)V

    invoke-super {p0, v0}, Landroid/support/car/input/CarRestrictedEditText;->setCarEditableListener(Landroid/support/car/input/CarEditableListener;)V

    return-void
.end method
