.class public Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/core/app/NotificationCompat$Extender;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender$Builder;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Ljava/lang/Long;

.field private c:Ljava/lang/CharSequence;

.field private d:Ljava/lang/CharSequence;

.field private e:Landroid/graphics/Bitmap;

.field private f:I

.field private g:Landroid/content/Intent;

.field private h:I

.field private i:I

.field private j:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->h:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->i:I

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Notification;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->h:I

    iput v0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->i:I

    invoke-static {p1}, Landroidx/core/app/NotificationCompat;->getExtras(Landroid/app/Notification;)Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroidx/core/app/NotificationCompat;->getExtras(Landroid/app/Notification;)Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "android.car.EXTENSIONS"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    const-string v1, "com.google.android.gms.car.support.CarNotificationExtender.EXTENDED"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->a:Z

    const-string v1, "content_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->b:Ljava/lang/Long;

    const-string v1, "android.title"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->c:Ljava/lang/CharSequence;

    const-string v1, "subtitle"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->d:Ljava/lang/CharSequence;

    const-string v1, "thumbnail"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->e:Landroid/graphics/Bitmap;

    const-string v1, "action_icon"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->f:I

    const-string v1, "content_intent"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    iput-object v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->g:Landroid/content/Intent;

    const-string v1, "app_color"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->h:I

    const-string v1, "app_night_color"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->i:I

    const-string v0, "heads_up_visibility"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->j:Z

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->f:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;Landroid/content/Intent;)Landroid/content/Intent;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->g:Landroid/content/Intent;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->e:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;)Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->c:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->c:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->b:Ljava/lang/Long;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->j:Z

    return p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;)I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->f:I

    return p0
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->h:I

    return p1
.end method

.method static synthetic b(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->d:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->i:I

    return p1
.end method

.method static synthetic c(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->j:Z

    return p0
.end method

.method static synthetic d(Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->e:Landroid/graphics/Bitmap;

    return-object p0
.end method


# virtual methods
.method public extend(Landroidx/core/app/NotificationCompat$Builder;)Landroidx/core/app/NotificationCompat$Builder;
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "com.google.android.gms.car.support.CarNotificationExtender.EXTENDED"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "content_id"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->b:Ljava/lang/Long;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v1, "android.title"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->c:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "subtitle"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v1, "thumbnail"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->e:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "action_icon"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->f:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "content_intent"

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->g:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "app_color"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->h:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "app_night_color"

    iget v2, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->i:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "heads_up_visibility"

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->j:Z

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    const-string v1, "android.car.EXTENSIONS"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object p1
.end method

.method public getActionIconResId()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->f:I

    return p0
.end method

.method public getActionIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->g:Landroid/content/Intent;

    return-object p0
.end method

.method public getBackgroundColor()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->h:I

    return p0
.end method

.method public getContentId()Ljava/lang/Long;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->b:Ljava/lang/Long;

    return-object p0
.end method

.method public getNightBackgroundColor()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->i:I

    return p0
.end method

.method public getShouldShowAsHeadsUp()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->j:Z

    return p0
.end method

.method public getSubtitle()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->d:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public getThumbnail()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->e:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->c:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public isExtended()Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/apps/auto/sdk/notification/CarNotificationExtender;->a:Z

    return p0
.end method
