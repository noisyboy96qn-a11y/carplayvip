.class public Lcom/google/android/apps/auto/sdk/StatusBarController;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/google/android/apps/auto/sdk/t;

.field private final b:Lcom/google/android/gms/car/CarInfoManager$CarInfo;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/t;Lcom/google/android/gms/car/CarInfoManager$CarInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->b:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p2, :cond_2

    invoke-interface {p2}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->isHideProjectedClock()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideClock()V

    :cond_0
    invoke-interface {p2}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->isHideBatteryLevel()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideBatteryLevel()V

    :cond_1
    invoke-interface {p2}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->isHidePhoneSignal()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideConnectivityLevel()V

    :cond_2
    return-void
.end method


# virtual methods
.method public hideAppHeader()V
    .locals 2

    const-string v0, "CSL.StatusBarController"

    const-string v1, "hideAppHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideTitle()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideConnectivityLevel()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideBatteryLevel()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideClock()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->hideMicButton()V

    return-void
.end method

.method public hideBatteryLevel()V
    .locals 2

    const-string v0, "hideBatteryLevel"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->g()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error hiding battery level"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public hideClock()V
    .locals 2

    const-string v0, "hideClock"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->i()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error hiding clock"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public hideConnectivityLevel()V
    .locals 2

    const-string v0, "hideConnectivityLevel"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->e()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error hiding connectivity level"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public hideMicButton()V
    .locals 2

    const-string v0, "hideMicButton"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->k()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error hiding mic button"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public hideTitle()V
    .locals 2

    const-string v0, "hideTitle"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->c()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error hiding title"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public isTitleVisible()Z
    .locals 2

    const-string v0, "isTitleVisible"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->a()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const-string v0, "Error querying title visibility"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setAppBarAlpha(F)V
    .locals 2

    const-string v0, "setAppBarAlpha"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/t;->a(F)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "Error setting app bar alpha"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public setAppBarBackgroundColor(I)V
    .locals 2

    const-string v0, "setAppBarBackgroundColor"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/t;->b(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "Error setting app bar background color"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public setDayNightStyle(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "setDayNightStyle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/t;->a(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "Error setting day style"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 3

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x9

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "setTitle "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0, p1}, Lcom/google/android/apps/auto/sdk/t;->a(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "Error setting title"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showAppHeader()V
    .locals 2

    const-string v0, "CSL.StatusBarController"

    const-string v1, "showAppHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->showTitle()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->showConnectivityLevel()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->showBatteryLevel()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->showClock()V

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/StatusBarController;->showMicButton()V

    return-void
.end method

.method public showBatteryLevel()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->b:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    const-string v1, "CSL.StatusBarController"

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->isHideBatteryLevel()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Battery level is forced to be hidden."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "showBatteryLevel"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->f()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error showing battery level"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showClock()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->b:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    const-string v1, "CSL.StatusBarController"

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->isHideProjectedClock()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Projected clock is forced to be hidden."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "showClock"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->h()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error showing clock"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showConnectivityLevel()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->b:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    const-string v1, "CSL.StatusBarController"

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->isHidePhoneSignal()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Phone signal is forced to be hidden."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "showConnectivityLevel"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->d()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error showing connectivity level"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showMicButton()V
    .locals 2

    const-string v0, "showMicButton"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->j()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error showing mic button"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showTitle()V
    .locals 2

    const-string v0, "showTitle"

    const-string v1, "CSL.StatusBarController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/StatusBarController;->a:Lcom/google/android/apps/auto/sdk/t;

    invoke-interface {p0}, Lcom/google/android/apps/auto/sdk/t;->b()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Error showing title"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
