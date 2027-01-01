.class public final Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final refs:Ljava/util/ArrayList;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;->refs:Ljava/util/ArrayList;
    return-void
.end method

.method public run()V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;->refs:Ljava/util/ArrayList;
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->tryBegin(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :try_start
    const-string v2, "Загрузка уже идёт. Дождитесь её завершения и повторите."
    invoke-virtual {v0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
    :try_start
    invoke-static {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->runAll(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    invoke-static {}, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->end()V
    return-void
    :catch
    move-exception v2
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "Ошибка установки: "
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    invoke-static {}, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->end()V
    return-void
.end method
