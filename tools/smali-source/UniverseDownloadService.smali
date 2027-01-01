.class public final Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;
.super Landroid/app/Service;

# Keeps the process and CPU alive while the existing installer threads run.
.field private static final jobs:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static volatile live:Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;
.field private lock:Landroid/os/PowerManager$WakeLock;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->jobs:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void
.end method

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Service;-><init>()V
    return-void
.end method

# false while another download is running; the check and the claim are one atomic step
.method public static tryBegin(Landroid/content/Context;)Z
    .locals 3
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->jobs:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, 0x0
    const/4 v2, 0x1
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z
    move-result v0
    if-nez v0, :claimed
    return v1
    :claimed
    :try_start
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end
    const/4 v0, 0x1
    return v0
    :failed
    move-exception v0
    const/4 v0, 0x1
    return v0
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
.end method

# Never stopService(): that crashes if startForeground() has not run yet.
.method public static end()V
    .locals 1
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->jobs:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I
    move-result v0
    if-gtz v0, :done
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->live:Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V
    :done
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 7
    :try_start
    const-string v0, "universe_download"
    const-string v1, "notification"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/NotificationManager;
    new-instance v2, Landroid/app/NotificationChannel;
    const-string v3, "Загрузка модов"
    const/4 v4, 0x2
    invoke-direct {v2, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    new-instance v1, Landroid/app/Notification$Builder;
    invoke-direct {v1, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v0, 0x1080081    # android.R.drawable.stat_sys_download
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    const-string v0, "Universe: загружаются моды"
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    const/4 v0, 0x1
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v1
    const/4 v0, 0x7
    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    sput-object p0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->live:Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->lock:Landroid/os/PowerManager$WakeLock;
    if-nez v1, :locked
    const-string v1, "power"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/os/PowerManager;
    const/4 v2, 0x1
    const-string v3, "universe:download"
    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;
    move-result-object v1
    const-wide/32 v2, 0x1499700    # 6 hours
    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->lock:Landroid/os/PowerManager$WakeLock;
    :locked
    sget-object v1, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->jobs:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v1
    if-gtz v1, :done
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    :try_end
    :done
    const/4 v0, 0x2
    return v0
    :failed
    move-exception v0
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    goto :done
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
.end method

# Android 15 ends dataSync services after its time limit.
.method public onTimeout(II)V
    .locals 0
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    return-void
.end method

.method public onDestroy()V
    .locals 2
    const/4 v0, 0x0
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->live:Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->lock:Landroid/os/PowerManager$WakeLock;
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z
    move-result v0
    if-eqz v0, :done
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V
    :done
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
