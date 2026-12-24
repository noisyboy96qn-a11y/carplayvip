.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    iput-boolean p2, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda59;->f$1:Z

    check-cast p1, Lcom/google/android/play/core/appupdate/AppUpdateInfo;

    invoke-static {v0, p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->$r8$lambda$SlTpe4JqvexiS5GfNSR49hrNJ9I(Lcom/otonoj1301/ytcar/MainActivity;ZLcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    return-void
.end method
