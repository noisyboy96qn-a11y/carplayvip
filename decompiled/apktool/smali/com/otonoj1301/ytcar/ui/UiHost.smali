.class public interface abstract Lcom/otonoj1301/ytcar/ui/UiHost;
.super Ljava/lang/Object;
.source "UiHost.java"


# virtual methods
.method public abstract context()Landroid/content/Context;
.end method

.method public abstract createEditor()Landroid/widget/EditText;
.end method

.method public abstract isCar()Z
.end method

.method public onFullViewChanged(Z)V
    .locals 0

    return-void
.end method

.method public abstract requestVoicePermission(Ljava/lang/Runnable;)V
.end method

.method public abstract startInput(Landroid/widget/EditText;)V
.end method

.method public abstract stopInput()V
.end method

.method public abstract window()Landroid/view/Window;
.end method
