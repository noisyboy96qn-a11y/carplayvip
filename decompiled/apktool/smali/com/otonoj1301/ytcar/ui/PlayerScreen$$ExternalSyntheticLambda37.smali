.class public final synthetic Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field public final synthetic f$1:Lcom/otonoj1301/ytcar/ui/UiHost;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/UiHost;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;->f$1:Lcom/otonoj1301/ytcar/ui/UiHost;

    return-void
.end method


# virtual methods
.method public final onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;->f$1:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-static {v0, p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->$r8$lambda$kmNFiV6lVBhzoDgzCJ2HbGih8VA(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/UiHost;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method
