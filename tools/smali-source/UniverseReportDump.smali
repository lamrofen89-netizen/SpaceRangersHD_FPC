.class public final Lio/github/pakompom/spacerangershd/tools/UniverseReportDump;
.super Ljava/lang/Object;
.source "UniverseReportDump.java"

# Temporary diagnostic export. Replaces the previous report on each ModCFG check.
# Destination: app files/user/Save/universe-modcfg-report.txt
.method public static write(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v0
    new-instance v1, Ljava/io/File;
    const-string v2, "user"
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v2, Ljava/io/File;
    const-string v3, "Save"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    move-object v1, v2
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z
    move-result v2
    if-nez v2, :dir_ready
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    move-result v2
    if-eqz v2, :done
    :dir_ready
    new-instance v2, Ljava/io/File;
    const-string v3, "universe-modcfg-report.txt"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/BufferedWriter;
    new-instance v3, Ljava/io/FileWriter;
    const/4 v4, 0x0
    invoke-direct {v3, v2, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    invoke-direct {v1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual {v1, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->newLine()V
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->flush()V
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :done
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
