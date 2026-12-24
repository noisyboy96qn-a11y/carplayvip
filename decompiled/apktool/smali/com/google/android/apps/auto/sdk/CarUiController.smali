.class public Lcom/google/android/apps/auto/sdk/CarUiController;
.super Lcom/google/android/apps/auto/sdk/ac;


# instance fields
.field private b:Lcom/google/android/apps/auto/sdk/StatusBarController;

.field private c:Lcom/google/android/apps/auto/sdk/DrawerController;

.field private d:Lcom/google/android/apps/auto/sdk/MenuController;

.field private e:Lcom/google/android/apps/auto/sdk/SearchController;

.field private f:I

.field private g:Ljava/lang/reflect/Method;

.field private h:Ljava/lang/reflect/Method;

.field private i:Ljava/lang/reflect/Method;

.field private j:Ljava/lang/reflect/Method;

.field private k:Ljava/lang/reflect/Method;

.field private l:Ljava/lang/reflect/Method;

.field private m:Ljava/lang/reflect/Method;

.field private n:Ljava/lang/reflect/Method;

.field private o:Ljava/lang/reflect/Method;

.field private p:Ljava/lang/reflect/Method;

.field private q:Ljava/lang/reflect/Method;

.field private r:Ljava/lang/reflect/Method;

.field private s:Ljava/lang/reflect/Method;

.field private t:Ljava/lang/reflect/Method;

.field private u:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Lcom/google/android/apps/auto/sdk/ad;Lcom/google/android/gms/car/input/InputManager;Landroid/view/LayoutInflater$Factory;Lcom/google/android/gms/car/CarInfoManager$CarInfo;)V
    .locals 4

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/ad;->b()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/ad;->a()Landroid/content/Context;

    move-result-object v1

    filled-new-array {v0, v1, p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v0, "com.google.android.gearhead.appdecor.CarUiEntry"

    invoke-direct {p0, p1, v0, p3}, Lcom/google/android/apps/auto/sdk/ac;-><init>(Lcom/google/android/apps/auto/sdk/ad;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p3, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->m:Ljava/lang/reflect/Method;

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p3, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    iput p3, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->f:I

    iget-object p3, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->p:Ljava/lang/reflect/Method;

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p3, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/IBinder;

    const/4 v1, 0x0

    if-nez p3, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    const-string v2, "com.google.android.apps.auto.sdk.IStatusBarController"

    invoke-interface {p3, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v2

    instance-of v3, v2, Lcom/google/android/apps/auto/sdk/t;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/google/android/apps/auto/sdk/t;

    goto :goto_0

    :cond_1
    new-instance v2, Lcom/google/android/apps/auto/sdk/u;

    invoke-direct {v2, p3}, Lcom/google/android/apps/auto/sdk/u;-><init>(Landroid/os/IBinder;)V

    :goto_0
    new-instance p3, Lcom/google/android/apps/auto/sdk/StatusBarController;

    invoke-direct {p3, v2, p4}, Lcom/google/android/apps/auto/sdk/StatusBarController;-><init>(Lcom/google/android/apps/auto/sdk/t;Lcom/google/android/gms/car/CarInfoManager$CarInfo;)V

    iput-object p3, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->b:Lcom/google/android/apps/auto/sdk/StatusBarController;

    iget-object p3, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->r:Ljava/lang/reflect/Method;

    new-array p4, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p3, p4}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/IBinder;

    if-nez p3, :cond_2

    move-object p4, v1

    goto :goto_1

    :cond_2
    const-string p4, "com.google.android.apps.auto.sdk.IMenuController"

    invoke-interface {p3, p4}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p4

    instance-of v2, p4, Lcom/google/android/apps/auto/sdk/m;

    if-eqz v2, :cond_3

    check-cast p4, Lcom/google/android/apps/auto/sdk/m;

    goto :goto_1

    :cond_3
    new-instance p4, Lcom/google/android/apps/auto/sdk/n;

    invoke-direct {p4, p3}, Lcom/google/android/apps/auto/sdk/n;-><init>(Landroid/os/IBinder;)V

    :goto_1
    new-instance p3, Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/ad;->b()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p3, p1, p4}, Lcom/google/android/apps/auto/sdk/MenuController;-><init>(Landroid/content/Context;Lcom/google/android/apps/auto/sdk/m;)V

    iput-object p3, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->d:Lcom/google/android/apps/auto/sdk/MenuController;

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->q:Ljava/lang/reflect/Method;

    new-array p3, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p3}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IBinder;

    if-nez p1, :cond_4

    move-object p3, v1

    goto :goto_2

    :cond_4
    const-string p3, "com.google.android.apps.auto.sdk.IDrawerController"

    invoke-interface {p1, p3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p3

    instance-of p4, p3, Lcom/google/android/apps/auto/sdk/e;

    if-eqz p4, :cond_5

    check-cast p3, Lcom/google/android/apps/auto/sdk/e;

    goto :goto_2

    :cond_5
    new-instance p3, Lcom/google/android/apps/auto/sdk/f;

    invoke-direct {p3, p1}, Lcom/google/android/apps/auto/sdk/f;-><init>(Landroid/os/IBinder;)V

    :goto_2
    new-instance p1, Lcom/google/android/apps/auto/sdk/DrawerController;

    iget-object p4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->d:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-direct {p1, p3, p4}, Lcom/google/android/apps/auto/sdk/DrawerController;-><init>(Lcom/google/android/apps/auto/sdk/e;Lcom/google/android/apps/auto/sdk/MenuController;)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->c:Lcom/google/android/apps/auto/sdk/DrawerController;

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->s:Ljava/lang/reflect/Method;

    new-array p3, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p3}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IBinder;

    if-nez p1, :cond_6

    move-object p3, v1

    goto :goto_3

    :cond_6
    const-string p3, "com.google.android.apps.auto.sdk.IImeController"

    invoke-interface {p1, p3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p3

    instance-of p4, p3, Lcom/google/android/apps/auto/sdk/i;

    if-eqz p4, :cond_7

    check-cast p3, Lcom/google/android/apps/auto/sdk/i;

    goto :goto_3

    :cond_7
    new-instance p3, Lcom/google/android/apps/auto/sdk/j;

    invoke-direct {p3, p1}, Lcom/google/android/apps/auto/sdk/j;-><init>(Landroid/os/IBinder;)V

    :goto_3
    new-instance p1, Lcom/google/android/apps/auto/sdk/v;

    invoke-direct {p1, p3, p2, p0}, Lcom/google/android/apps/auto/sdk/v;-><init>(Lcom/google/android/apps/auto/sdk/i;Lcom/google/android/gms/car/input/InputManager;Lcom/google/android/apps/auto/sdk/CarUiController;)V

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->t:Ljava/lang/reflect/Method;

    new-array p2, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IBinder;

    if-nez p1, :cond_8

    goto :goto_4

    :cond_8
    const-string p2, "com.google.android.apps.auto.sdk.ISearchController"

    invoke-interface {p1, p2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p2

    instance-of p3, p2, Lcom/google/android/apps/auto/sdk/q;

    if-eqz p3, :cond_9

    move-object v1, p2

    check-cast v1, Lcom/google/android/apps/auto/sdk/q;

    goto :goto_4

    :cond_9
    new-instance v1, Lcom/google/android/apps/auto/sdk/s;

    invoke-direct {v1, p1}, Lcom/google/android/apps/auto/sdk/s;-><init>(Landroid/os/IBinder;)V

    :goto_4
    new-instance p1, Lcom/google/android/apps/auto/sdk/SearchController;

    invoke-direct {p1, v1}, Lcom/google/android/apps/auto/sdk/SearchController;-><init>(Lcom/google/android/apps/auto/sdk/q;)V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->e:Lcom/google/android/apps/auto/sdk/SearchController;

    return-void
.end method


# virtual methods
.method final a(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->u:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputConnection;

    return-object p0
.end method

.method public final a()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->g:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->o:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(Landroid/content/res/Configuration;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->l:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(Landroid/os/Bundle;)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->j:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->d:Lcom/google/android/apps/auto/sdk/MenuController;

    invoke-virtual {p0, p1}, Lcom/google/android/apps/auto/sdk/MenuController;->a(Landroid/os/Bundle;)V

    return-void
.end method

.method final a(Landroid/os/IBinder;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->i:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected final a([Ljava/lang/reflect/Method;)V
    .locals 8

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->a:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Initializing %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "CSL.CarUiController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    array-length v0, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_10

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v6, "createInputConnection"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_1

    :cond_0
    const/16 v7, 0xe

    goto/16 :goto_1

    :sswitch_1
    const-string v6, "getStatusBarController"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_1

    :cond_1
    const/16 v7, 0xd

    goto/16 :goto_1

    :sswitch_2
    const-string v6, "onConfigurationChanged"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_1

    :cond_2
    const/16 v7, 0xc

    goto/16 :goto_1

    :sswitch_3
    const-string v6, "getSearchController"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    :cond_3
    const/16 v7, 0xb

    goto/16 :goto_1

    :sswitch_4
    const-string v6, "getAppLayout"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_1

    :cond_4
    const/16 v7, 0xa

    goto/16 :goto_1

    :sswitch_5
    const-string v6, "getContentContainerId"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_1

    :cond_5
    const/16 v7, 0x9

    goto/16 :goto_1

    :sswitch_6
    const-string v6, "getImeController"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_1

    :cond_6
    const/16 v7, 0x8

    goto/16 :goto_1

    :sswitch_7
    const-string v6, "getDrawerController"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_1

    :cond_7
    const/4 v7, 0x7

    goto :goto_1

    :sswitch_8
    const-string v6, "getMenuController"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_1

    :cond_8
    const/4 v7, 0x6

    goto :goto_1

    :sswitch_9
    const-string v6, "requestXRayScan"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    goto :goto_1

    :cond_9
    const/4 v7, 0x5

    goto :goto_1

    :sswitch_a
    const-string v6, "onStop"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto :goto_1

    :cond_a
    const/4 v7, 0x4

    goto :goto_1

    :sswitch_b
    const-string v6, "onRestoreInstanceState"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    goto :goto_1

    :cond_b
    const/4 v7, 0x3

    goto :goto_1

    :sswitch_c
    const-string v6, "onStart"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_1

    :cond_c
    const/4 v7, 0x2

    goto :goto_1

    :sswitch_d
    const-string v6, "onSaveInstanceState"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_1

    :cond_d
    const/4 v7, 0x1

    goto :goto_1

    :sswitch_e
    const-string v6, "startCarActivity"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto :goto_1

    :cond_e
    move v7, v2

    :goto_1
    packed-switch v7, :pswitch_data_0

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Unmapped public method %s"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Annotations for %s"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getAnnotations()[Ljava/lang/annotation/Annotation;

    move-result-object v4

    array-length v5, v4

    move v6, v2

    :goto_2
    if-ge v6, v5, :cond_f

    aget-object v7, v4, v6

    invoke-interface {v7}, Ljava/lang/annotation/Annotation;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :pswitch_0
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->u:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_1
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->p:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_2
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->l:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_3
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->t:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_4
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->n:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_5
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->m:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_6
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->s:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_7
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->q:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_8
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->r:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_9
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->i:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_a
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->h:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_b
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->j:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_c
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->g:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_d
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->k:Ljava/lang/reflect/Method;

    goto :goto_3

    :pswitch_e
    iput-object v4, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->o:Ljava/lang/reflect/Method;

    :cond_f
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_10
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7cdd8abf -> :sswitch_e
        -0x58e5dda0 -> :sswitch_d
        -0x4faf663d -> :sswitch_c
        -0x46b61a73 -> :sswitch_b
        -0x3c607d7f -> :sswitch_a
        -0x160c3a22 -> :sswitch_9
        0x2b633751 -> :sswitch_8
        0x3037e6e3 -> :sswitch_7
        0x32cb9687 -> :sswitch_6
        0x3a9db939 -> :sswitch_5
        0x4bd8f5f5 -> :sswitch_4
        0x4ebe1ada -> :sswitch_3
        0x50e1c15d -> :sswitch_2
        0x6ef23607 -> :sswitch_1
        0x7ad57dac -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->h:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final b(Landroid/os/Bundle;)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->k:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->d:Lcom/google/android/apps/auto/sdk/MenuController;

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/MenuController;->d:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/MenuController;->d:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/MenuController;->d:Ljava/util/Stack;

    invoke-virtual {v2, v1}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-string p0, "com.google.android.apps.auto.sdk.MenuController.KEY_SUBMENU_PATH"

    invoke-virtual {p1, p0, v0}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    return-void
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->f:I

    return p0
.end method

.method public final d()Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->n:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/apps/auto/sdk/CarUiController;->a(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method public getDrawerController()Lcom/google/android/apps/auto/sdk/DrawerController;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->c:Lcom/google/android/apps/auto/sdk/DrawerController;

    return-object p0
.end method

.method public getMenuController()Lcom/google/android/apps/auto/sdk/MenuController;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->d:Lcom/google/android/apps/auto/sdk/MenuController;

    return-object p0
.end method

.method public getSearchController()Lcom/google/android/apps/auto/sdk/SearchController;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->e:Lcom/google/android/apps/auto/sdk/SearchController;

    return-object p0
.end method

.method public getStatusBarController()Lcom/google/android/apps/auto/sdk/StatusBarController;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/CarUiController;->b:Lcom/google/android/apps/auto/sdk/StatusBarController;

    return-object p0
.end method
