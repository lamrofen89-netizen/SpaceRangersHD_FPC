.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final parsed:Ljava/util/ArrayList;
.field private final success:Z

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;Z)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;->parsed:Ljava/util/ArrayList;
    iput-boolean p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;->success:Z
    return-void
.end method

.method public run()V
    .locals 6
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-boolean v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;->success:Z
    if-eqz v1, :failed
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;->parsed:Ljava/util/ArrayList;
    sput-object v1, Lio/github/pakompom/spacerangershd/tools/UniverseState;->cfg:Ljava/util/ArrayList;
    invoke-virtual {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updateImportStatus()V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "ModCFG импортирован. Модов в списке: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v3, ". Загрузка каталога..."
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    new-instance v2, Ljava/lang/Thread;
    new-instance v3, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;
    const/4 v4, 0x0
    invoke-direct {v3, v0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    return-void
    :failed
    const-string v1, "Не удалось скопировать ModCFG в игровую папку. Импорт не применён."
    invoke-virtual {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    return-void
.end method
