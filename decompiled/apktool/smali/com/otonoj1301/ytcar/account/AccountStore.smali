.class public final Lcom/otonoj1301/ytcar/account/AccountStore;
.super Ljava/lang/Object;
.source "AccountStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/account/AccountStore$Session;
    }
.end annotation


# static fields
.field private static final PREFERENCES:Ljava/lang/String; = "ytcar_account"


# instance fields
.field private final preferences:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "ytcar_account"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static normalizeEmail(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    .line 65
    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public hasActiveAccess()Z
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/account/AccountStore;->hasSession()Z

    move-result p0

    return p0
.end method

.method public hasExpiredAccess()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public hasSession()Z
    .locals 4

    .line 27
    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "authorized"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "email"

    .line 28
    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "device_id"

    .line 29
    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v2
.end method

.method public invalidate()V
    .locals 2

    .line 49
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "authorized"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public rememberedEmail()Ljava/lang/String;
    .locals 2

    .line 53
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "email"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public saveActivation(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 1

    .line 18
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "email"

    .line 19
    invoke-static {p1}, Lcom/otonoj1301/ytcar/account/AccountStore;->normalizeEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "device_id"

    .line 20
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x0

    .line 21
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string p2, "remaining_activations"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "authorized"

    const/4 p2, 0x1

    .line 22
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 23
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public session()Lcom/otonoj1301/ytcar/account/AccountStore$Session;
    .locals 5

    .line 41
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/account/AccountStore;->hasSession()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 42
    :cond_0
    new-instance v0, Lcom/otonoj1301/ytcar/account/AccountStore$Session;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "email"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v4, "device_id"

    .line 43
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/AccountStore;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "remaining_activations"

    const/4 v4, 0x0

    .line 44
    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Lcom/otonoj1301/ytcar/account/AccountStore$Session;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public signOut()V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/account/AccountStore;->invalidate()V

    return-void
.end method
