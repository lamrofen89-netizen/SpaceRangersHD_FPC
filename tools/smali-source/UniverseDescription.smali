.class public final Lio/github/pakompom/spacerangershd/tools/UniverseDescription;
.super Ljava/lang/Object;

# url: "file:<local ModuleInfo>", "name:<release asset>" (row of the repo README) or http.
.method public static load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    if-eqz p0, :none
    :try_start
    const-string v0, "name:"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_release
    const/4 v0, 0x5
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->resolveReadme(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseDescription;->row(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :not_release
    const-string v0, "file:"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :web
    new-instance v0, Ljava/io/RandomAccessFile;
    const/4 v1, 0x5
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "r"
    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J
    move-result-wide v1
    long-to-int v1, v1
    const/high16 v2, 0x100000
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I
    move-result v1
    new-array v1, v1, [B
    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->decode([B)Ljava/lang/String;
    move-result-object v0
    goto :info
    :web
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->httpText(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :info
    if-eqz v0, :none
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseDescription;->info(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    return-object v0
    :failed
    move-exception v0
    :none
    const-string v0, "Описание появится после установки мода."
    return-object v0
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
.end method

# SmallDescription and FullDescription lines of ModuleInfo, without <color> tags.
.method private static info(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "\\r?\\n"
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    :loop
    array-length v3, v1
    if-ge v2, v3, :done
    aget-object v3, v1, v2
    add-int/lit8 v2, v2, 0x1
    const/16 v4, 0x3d
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I
    move-result v4
    if-ltz v4, :loop
    const/4 v5, 0x0
    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    const-string v6, "SmallDescription"
    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v6
    if-nez v6, :take
    const-string v6, "FullDescription"
    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :loop
    :take
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "<[^>]*>"
    const-string v5, ""
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, "\n"
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :loop
    :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :ret
    const-string v0, "Автор не добавил описание в ModuleInfo.txt."
    :ret
    return-object v0
.end method

# README table "| [archive](url) | what it does | size |": only this archive's row.
.method private static row(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    if-eqz p0, :null
    const-string v0, "\\r?\\n"
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    const-string v1, "["
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    :loop
    array-length v3, v0
    if-ge v2, v3, :none
    aget-object v3, v0, v2
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :loop
    const-string v4, "\\|"
    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v4
    array-length v5, v4
    const/4 v6, 0x4
    if-lt v5, v6, :loop
    const/4 v0, 0x2
    aget-object v0, v4, v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    const-string v1, "\n\nРазмер: "
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x3
    aget-object v1, v4, v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :none
    const-string v0, "В README репозитория нет отдельного описания этого архива."
    return-object v0
    :null
    const/4 v0, 0x0
    return-object v0
.end method
