.class public final Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final mode:I

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;->mode:I
    return-void
.end method

.method public run()V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;->mode:I
    :try_start
    invoke-static {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->run(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v2
    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "catalog.task.exception mode="
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v1, " | "
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;->write(Landroid/content/Context;Ljava/lang/String;)V
    const-string v3, "Ошибка: "
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
.end method
