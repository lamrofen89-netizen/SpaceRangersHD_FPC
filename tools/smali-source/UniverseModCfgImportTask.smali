.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final source:Landroid/net/Uri;
.field private final parsed:Ljava/util/ArrayList;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Landroid/net/Uri;Ljava/util/ArrayList;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->source:Landroid/net/Uri;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->parsed:Ljava/util/ArrayList;
    return-void
.end method

.method public run()V
    .locals 13
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    const/4 v8, 0x0

    :try_start
    iget-object v9, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-static {v9}, Lio/github/pakompom/spacerangershd/GameFiles;->acquire(Landroid/content/Context;)Lio/github/pakompom/spacerangershd/GameFiles;
    move-result-object v1

    iget-object v9, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v9}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v9
    new-instance v10, Ljava/io/File;
    const-string v11, "game/Mods"
    invoke-direct {v10, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z
    move-result v11
    if-eqz v11, :copy_failed

    new-instance v9, Ljava/io/File;
    const-string v11, "ModCFG.txt.part"
    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    move-object v2, v9
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->deleteQuietly(Ljava/io/File;)V

    iget-object v9, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v9
    iget-object v10, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->source:Landroid/net/Uri;
    invoke-virtual {v9, v10}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v3
    if-eqz v3, :copy_failed

    new-instance v9, Ljava/io/FileOutputStream;
    invoke-direct {v9, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    move-object v4, v9
    const v5, 0x10000
    new-array v5, v5, [B
    :copy_loop
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I
    move-result v6
    if-ltz v6, :copy_eof
    if-lez v6, :copy_loop
    const/4 v7, 0x0
    invoke-virtual {v4, v5, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    goto :copy_loop

    :copy_eof
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v4, 0x0
    invoke-static {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v3, 0x0

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z
    move-result v6
    if-eqz v6, :copy_failed
    invoke-virtual {v2}, Ljava/io/File;->length()J
    move-result-wide v6
    const-wide/16 v8, 0x0
    cmp-long v6, v6, v8
    if-lez v6, :copy_failed

    const-string v6, "game/Mods/ModCFG.txt"
    invoke-virtual {v1, v2, v6}, Lio/github/pakompom/spacerangershd/GameFiles;->replace(Ljava/io/File;Ljava/lang/String;)V
    const/4 v0, 0x1
    goto :cleanup

    :copy_failed
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v4, 0x0
    invoke-static {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v3, 0x0
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->deleteQuietly(Ljava/io/File;)V

    :cleanup
    if-eqz v1, :cleanup_done
    :close_lock_start
    invoke-virtual {v1}, Lio/github/pakompom/spacerangershd/GameFiles;->close()V
    :close_lock_end
    .catch Ljava/lang/Exception; {:close_lock_start .. :close_lock_end} :close_lock_error
    goto :cleanup_done
    :close_lock_error
    move-exception v10
    :cleanup_done
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :operation_error
    goto :post

    :operation_error
    move-exception v10
    const/4 v0, 0x0
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->deleteQuietly(Ljava/io/File;)V
    if-eqz v1, :post
    :exception_close_lock
    invoke-virtual {v1}, Lio/github/pakompom/spacerangershd/GameFiles;->close()V
    :exception_close_lock_end
    .catch Ljava/lang/Exception; {:exception_close_lock .. :exception_close_lock_end} :exception_close_ignored
    goto :post
    :exception_close_ignored
    move-exception v11

    :post
    new-instance v12, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;
    iget-object v9, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v10, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->parsed:Ljava/util/ArrayList;
    invoke-direct {v12, v9, v10, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportResult;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;Z)V
    iget-object v9, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImportTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v9, v12}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .locals 1
    if-eqz p0, :close_done
    :try_close
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_close_end
    .catch Ljava/lang/Exception; {:try_close .. :try_close_end} :close_error
    goto :close_done
    :close_error
    move-exception v0
    :close_done
    return-void
.end method

.method private static deleteQuietly(Ljava/io/File;)V
    .locals 1
    if-eqz p0, :delete_done
    :try_delete
    invoke-virtual {p0}, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :delete_done
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_delete_end
    .catch Ljava/lang/Exception; {:try_delete .. :try_delete_end} :delete_error
    goto :delete_done
    :delete_error
    move-exception v0
    :delete_done
    return-void
.end method
