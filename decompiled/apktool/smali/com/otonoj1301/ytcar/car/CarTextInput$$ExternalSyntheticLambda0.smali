.class public final synthetic Lcom/otonoj1301/ytcar/car/CarTextInput$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/support/car/input/CarEditableListener;


# instance fields
.field public final synthetic f$0:Lcom/google/android/gms/car/input/CarEditableListener;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/car/input/CarEditableListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/car/CarTextInput$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/gms/car/input/CarEditableListener;

    return-void
.end method


# virtual methods
.method public final onUpdateSelection(IIII)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/car/CarTextInput$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/gms/car/input/CarEditableListener;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/google/android/gms/car/input/CarEditableListener;->onUpdateSelection(IIII)V

    return-void
.end method
