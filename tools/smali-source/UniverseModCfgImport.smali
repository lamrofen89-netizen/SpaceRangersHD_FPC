.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;
.super Ljava/lang/Object;

# SAF single-document import using the same GameFiles lock and transactional
# replace primitive as the regular file manager.
.method public static copyToInternal(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 13
    const/4 v0, 0x0
    if-eqz p0, :done
    if-eqz p1, :done

    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0

    :try_start
    # Acquire the same process-wide game-files lock used by ModsFileManager.
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/GameFiles;->acquire(Landroid/content/Context;)Lio/github/pakompom/spacerangershd/GameFiles;
    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v4
    new-instance v6, Ljava/io/File;
    const-string v7, "game/Mods"
    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z
    move-result v7
    if-eqz v7, :failed

    # Stage beside the destination, then let GameFiles.replace perform the
    # same backup/rollback transaction used by the launcher file pipeline.
    new-instance v5, Ljava/io/File;
    const-string v7, "ModCFG.txt.part"
    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->safeDelete(Ljava/io/File;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v6
    invoke-virtual {v6, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v1
    if-eqz v1, :failed

    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const v6, 0x10000
    new-array v6, v6, [B
    :copy_loop
    invoke-virtual {v1, v6}, Ljava/io/InputStream;->read([B)I
    move-result v7
    if-ltz v7, :copy_done
    if-lez v7, :copy_loop
    const/4 v8, 0x0
    invoke-virtual {v2, v6, v8, v7}, Ljava/io/OutputStream;->write([BII)V
    goto :copy_loop

    :copy_done
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v2, 0x0
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v1, 0x0

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z
    move-result v6
    if-eqz v6, :failed
    invoke-virtual {v5}, Ljava/io/File;->length()J
    move-result-wide v6
    const-wide/16 v8, 0x0
    cmp-long v6, v6, v8
    if-lez v6, :failed

    const-string v6, "game/Mods/ModCFG.txt"
    invoke-virtual {v3, v5, v6}, Lio/github/pakompom/spacerangershd/GameFiles;->replace(Ljava/io/File;Ljava/lang/String;)V
    const/4 v0, 0x1
    goto :cleanup

    :failed
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v2, 0x0
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v1, 0x0
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->safeDelete(Ljava/io/File;)V
    :cleanup
    if-eqz v3, :after_lock
    invoke-virtual {v3}, Lio/github/pakompom/spacerangershd/GameFiles;->close()V
    const/4 v3, 0x0
    :after_lock
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :exception
    goto :done

    :exception
    move-exception v10
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfgImport;->safeDelete(Ljava/io/File;)V
    if-eqz v3, :done
    :close_lock
    invoke-virtual {v3}, Lio/github/pakompom/spacerangershd/GameFiles;->close()V
    :close_lock_end
    .catch Ljava/lang/Exception; {:close_lock .. :close_lock_end} :ignore_lock
    goto :done
    :ignore_lock
    move-exception v11
    :done
    return v0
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

.method private static safeDelete(Ljava/io/File;)V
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
