.class public final Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    return-void
.end method

.method public run()V
    .locals 5
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    new-instance v2, Ljava/io/File;
    const-string v3, "game"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/File;
    const-string v3, "Mods"
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v2, Ljava/io/File;
    const-string v3, "ModCFG.txt"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z
    move-result v4
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;
    invoke-direct {v1, v0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Z)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
