.class public final Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;
.super Ljava/lang/Object;

.method public static file(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/io/File;
    .locals 4
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "game"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/File;
    const-string v2, ".univ_registry.txt"
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    return-object v1
.end method

# repo|asset -> "digest|tag"
.method public static load(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashMap;
    .locals 9
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;->file(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/io/File;
    move-result-object v1
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readFile(Ljava/io/File;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :ret
    const-string v2, "\\r?\\n"
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :ret
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    const-string v5, "\\|"
    const/4 v6, -0x1
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v4
    array-length v5, v4
    const/4 v6, 0x4
    if-lt v5, v6, :loop
    const/4 v5, 0x0
    aget-object v6, v4, v5
    const-string v7, "|"
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const/4 v5, 0x1
    aget-object v8, v4, v5
    invoke-virtual {v6, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const/4 v5, 0x2
    aget-object v8, v4, v5
    invoke-virtual {v8, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const/4 v5, 0x3
    aget-object v5, v4, v5
    invoke-virtual {v8, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v0, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :loop
    :ret
    return-object v0
.end method

.method public static put(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    :try_start
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;->load(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashMap;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3, p4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v5
    :loop
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :write
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/util/Map$Entry;
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, "\n"
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :loop
    :write
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const-string v6, "UTF-8"
    invoke-virtual {v4, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v4
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;->file(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/io/File;
    move-result-object v6
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v7
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z
    new-instance v7, Ljava/io/FileOutputStream;
    invoke-direct {v7, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {v7, v4}, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method
