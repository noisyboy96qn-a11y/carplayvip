.class public Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/core/app/NotificationCompat$Extender;


# static fields
.field public static final TYPE_HERO:I = 0x0

.field public static final TYPE_NORMAL:I = 0x1


# instance fields
.field private a:Z

.field private b:Ljava/lang/Long;

.field private c:I

.field private d:Ljava/lang/CharSequence;

.field private e:Ljava/lang/CharSequence;

.field private f:Ljava/lang/CharSequence;

.field private g:Ljava/lang/CharSequence;

.field private h:Ljava/lang/CharSequence;

.field private i:Ljava/lang/CharSequence;

.field private j:Landroid/graphics/Bitmap;

.field private k:I

.field private l:I

.field private m:Landroid/content/Intent;

.field private n:Landroid/app/PendingIntent;

.field private o:I

.field private p:I

.field private q:Z

.field private r:Z

.field private s:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->c:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->o:I

    iput v1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->p:I

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->q:Z

    return-void
.end method

.method public constructor <init>(Landroid/app/Notification;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->c:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->o:I

    iput v1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->p:I

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->q:Z

    invoke-static {p1}, Landroidx/core/app/NotificationCompat;->getExtras(Landroid/app/Notification;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v2, "android.car.EXTENSIONS"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v2, "com.google.android.gms.car.support.CarNavExtender.EXTENDED"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->a:Z

    const-string v2, "content_id"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->b:Ljava/lang/Long;

    const-string v2, "type"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    iput v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->c:I

    const-string v2, "android.title"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->d:Ljava/lang/CharSequence;

    const-string v2, "android.title.night"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->e:Ljava/lang/CharSequence;

    const-string v2, "android.text"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->f:Ljava/lang/CharSequence;

    const-string v2, "android.text.night"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->g:Ljava/lang/CharSequence;

    const-string v2, "sub_text"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->h:Ljava/lang/CharSequence;

    const-string v2, "sub_text.night"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->i:Ljava/lang/CharSequence;

    const-string v2, "android.largeIcon"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->j:Landroid/graphics/Bitmap;

    const-string v2, "action_icon"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->k:I

    const-string v2, "action_icon.night"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->l:I

    const-string v2, "content_intent"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->m:Landroid/content/Intent;

    const-string v2, "content_pending_intent"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    iput-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->n:Landroid/app/PendingIntent;

    const-string v2, "app_color"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->o:I

    const-string v2, "app_night_color"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->p:I

    const-string v1, "stream_visibility"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->q:Z

    const-string v0, "heads_up_visibility"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->r:Z

    const-string v0, "ignore_in_stream"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->s:Z

    :cond_2
    :goto_1
    return-void
.end method

.method public static getType(Landroid/app/Notification;)I
    .locals 2

    invoke-static {p0}, Landroidx/core/app/NotificationCompat;->getExtras(Landroid/app/Notification;)Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "android.car.EXTENSIONS"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v1, "type"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method public static isExtended(Landroid/app/Notification;)Z
    .locals 1

    invoke-static {p0}, Landroidx/core/app/NotificationCompat;->getExtras(Landroid/app/Notification;)Landroid/os/Bundle;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "android.car.EXTENSIONS"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "com.google.android.gms.car.support.CarNavExtender.EXTENDED"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public extend(Landroidx/core/app/NotificationCompat$Builder;)Landroidx/core/app/NotificationCompat$Builder;
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "com.google.android.gms.car.support.CarNavExtender.EXTENDED"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "content_id"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->b:Ljava/lang/Long;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v1, "type"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->c:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "android.title"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "android.title.night"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->e:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "android.text"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->f:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "android.text.night"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->g:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "sub_text"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->h:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "sub_text.night"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->i:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "android.largeIcon"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "action_icon"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->k:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "action_icon.night"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->l:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "content_intent"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->m:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "content_pending_intent"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->n:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "app_color"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->o:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "app_night_color"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->p:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "stream_visibility"

    iget-boolean v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->q:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "heads_up_visibility"

    iget-boolean v2, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->r:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "ignore_in_stream"

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->s:Z

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    const-string v1, "android.car.EXTENSIONS"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object p1
.end method

.method public getActionIcon()I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->getActionIconDay()I

    move-result p0

    return p0
.end method

.method public getActionIconDay()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->k:I

    return p0
.end method

.method public getActionIconNight()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->l:I

    return p0
.end method

.method public getColor()I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->getColorDay()I

    move-result p0

    return p0
.end method

.method public getColorDay()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->o:I

    return p0
.end method

.method public getColorNight()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->p:I

    return p0
.end method

.method public getContentId()Ljava/lang/Long;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->b:Ljava/lang/Long;

    return-object p0
.end method

.method public getContentIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->m:Landroid/content/Intent;

    return-object p0
.end method

.method public getContentPendingIntent()Landroid/app/PendingIntent;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->n:Landroid/app/PendingIntent;

    return-object p0
.end method

.method public getContentText()Ljava/lang/CharSequence;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->getContentTextDay()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getContentTextDay()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->f:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getContentTextNight()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->g:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getContentTitle()Ljava/lang/CharSequence;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->getContentTitleDay()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getContentTitleDay()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->d:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getContentTitleNight()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->e:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getIgnoreInStream()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->s:Z

    return p0
.end method

.method public getLargeIcon()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->j:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getNightColor()I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->getColorNight()I

    move-result p0

    return p0
.end method

.method public getShowAsHeadsUp()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->r:Z

    return p0
.end method

.method public getShowInStream()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->q:Z

    return p0
.end method

.method public getSubText()Ljava/lang/CharSequence;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->getSubTextDay()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getSubTextDay()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->h:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getSubTextNight()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->i:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->c:I

    return p0
.end method

.method public isExtended()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->a:Z

    return p0
.end method

.method public setActionIcon(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->setActionIconDay(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;

    move-result-object p0

    return-object p0
.end method

.method public setActionIconDay(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->k:I

    return-object p0
.end method

.method public setActionIconNight(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->l:I

    return-object p0
.end method

.method public setColor(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->setColorDay(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;

    move-result-object p0

    return-object p0
.end method

.method public setColorDay(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->o:I

    return-object p0
.end method

.method public setColorNight(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->p:I

    return-object p0
.end method

.method public setContentId(J)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->b:Ljava/lang/Long;

    return-object p0
.end method

.method public setContentIntent(Landroid/content/Intent;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->m:Landroid/content/Intent;

    return-object p0
.end method

.method public setContentPendingIntent(Landroid/app/PendingIntent;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->n:Landroid/app/PendingIntent;

    return-object p0
.end method

.method public setContentText(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->setContentTextDay(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;

    move-result-object p0

    return-object p0
.end method

.method public setContentTextDay(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->f:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setContentTextNight(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->g:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setContentTitle(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->setContentTitleDay(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;

    move-result-object p0

    return-object p0
.end method

.method public setContentTitleDay(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->d:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setContentTitleNight(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->e:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setIgnoreInStream(Z)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->s:Z

    return-object p0
.end method

.method public setLargeIcon(Landroid/graphics/Bitmap;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->j:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public setNightColor(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->setColorNight(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;

    move-result-object p0

    return-object p0
.end method

.method public setShowAsHeadsUp(Z)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->r:Z

    return-object p0
.end method

.method public setShowInStream(Z)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->q:Z

    return-object p0
.end method

.method public setSubText(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->setSubTextDay(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;

    move-result-object p0

    return-object p0
.end method

.method public setSubTextDay(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->h:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setSubTextNight(Ljava/lang/CharSequence;)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->i:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setType(I)Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/nav/CarNavExtender;->c:I

    return-object p0
.end method
