.class public final synthetic Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda55;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$$ExternalSyntheticLambda55;->f$0:Lcom/otonoj1301/ytcar/MainActivity;

    check-cast p1, Landroid/content/pm/ServiceInfo;

    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/MainActivity;->$r8$lambda$RKhnkIy_nbBU18oYdqTqYL5OFiQ(Lcom/otonoj1301/ytcar/MainActivity;Landroid/content/pm/ServiceInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method
