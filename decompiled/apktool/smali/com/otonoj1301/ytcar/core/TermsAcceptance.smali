.class public final Lcom/otonoj1301/ytcar/core/TermsAcceptance;
.super Ljava/lang/Object;
.source "TermsAcceptance.java"


# static fields
.field private static final ACCEPTED_VERSION:Ljava/lang/String; = "accepted_version"

.field public static final CURRENT_VERSION:I = 0x1

.field private static final PREFERENCES:Ljava/lang/String; = "terms_acceptance"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accept(Landroid/content/Context;)V
    .locals 2

    .line 19
    const-string v0, "terms_acceptance"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "accepted_version"

    const/4 v1, 0x1

    .line 20
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static accepted(Landroid/content/Context;)Z
    .locals 2

    .line 14
    const-string v0, "terms_acceptance"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "accepted_version"

    .line 15
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    return v0

    :cond_0
    return v1
.end method
