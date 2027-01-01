.class public final Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;
.super Ljava/lang/Object;
.source "UniverseDebugLog.java"

# Append to both user-import and a persistent app-private fallback.
.method public static declared-synchronized write(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " | "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " | "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/io/File;
    const-string v3, "universe-manager.log"
    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v2, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;->append(Ljava/io/File;Ljava/lang/String;)V
    new-instance v2, Ljava/io/File;
    const-string v3, "user-import"
    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    move-result v3
    if-nez v3, :import_ready
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :import_ready
    new-instance v3, Ljava/io/File;
    const-string v4, "universe-manager.log"
    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v3, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;->append(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :done
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public static installCrashHandler(Landroid/content/Context;)V
    .locals 2
    :try_start_install
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v1
    instance-of v0, v1, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;
    if-nez v0, :install_done
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;
    invoke-direct {v0, p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :install_done
    :try_end_install
    .catch Ljava/lang/Exception; {:try_start_install .. :try_end_install} :catch_install
    return-void
    :catch_install
    move-exception v0
    return-void
.end method

.method private static append(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    :try_start_0
    new-instance v0, Ljava/io/BufferedWriter;
    new-instance v1, Ljava/io/FileWriter;
    const/4 v2, 0x1
    invoke-direct {v1, p0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->newLine()V
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->flush()V
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
