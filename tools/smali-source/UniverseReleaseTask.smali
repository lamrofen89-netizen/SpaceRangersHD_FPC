.class public final Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final id:Ljava/lang/String;
.field private final url:Ljava/lang/String;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;->id:Ljava/lang/String;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;->url:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 5
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;->id:Ljava/lang/String;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReleaseTask;->url:Ljava/lang/String;
    :try_start
    invoke-static {v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->releasePage(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v3
    invoke-virtual {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postHideProgress()V
    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "Ошибка: "
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
.end method
