.class public final Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;
.super Ljava/lang/Object;

# Build a recursive Git tree endpoint. repo must be owner/name, not a URL.
.method public static treeUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    if-eqz p0, :bad
    const-string v0, "https://api.github.com/repos/"
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "/git/trees/HEAD?recursive=1"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :bad
    const/4 v0, 0x0
    return-object v0
.end method

# Fetch a text file from the current repository tree without downloading Release assets.
# filename is ModuleInfo.txt or README.md. moduleId may be empty for root README fallback.
.method public static fetchText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    :try_start
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->treeUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :failed
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->httpText(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :failed
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v2, "sha"
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "tree"
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
    if-eqz v3, :failed
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I
    move-result v4
    const/4 v5, 0x0
    const/4 v6, 0x0
    :scan
    if-ge v5, v4, :scan_done
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
    add-int/lit8 v5, v5, 0x1
    if-eqz v7, :scan
    const-string v8, "type"
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, "blob"
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :scan
    const-string v8, "path"
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v8, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :scan
    const-string v9, "README.md"
    invoke-virtual {v9, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :check_parent
    const-string v9, "README.md"
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :scan
    :check_parent
    const-string v9, "/"
    invoke-virtual {v8, v9}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v9
    const-string v10, ""
    if-ltz v9, :parent_ready
    const/4 v11, 0x0
    invoke-virtual {v8, v11, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v10
    const-string v11, "/"
    invoke-virtual {v10, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v11
    add-int/lit8 v11, v11, 0x1
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v10
    :parent_ready
    if-eqz p1, :accept
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v11
    if-lez v11, :accept
    invoke-virtual {p1, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :scan
    :accept
    move-object v6, v8
    goto :scan_done
    :scan_done
    if-eqz v6, :failed
    const-string v0, "https://raw.githubusercontent.com/"
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v2, "HEAD"
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->httpText(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    return-object v0
    :failed
    const/4 v0, 0x0
    return-object v0
    :catch_error
    move-exception v0
    const/4 v0, 0x0
    return-object v0
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
.end method

.method public static fetchModuleInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    const-string v0, "ModuleInfo.txt"
    invoke-static {p0, p1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->fetchText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static fetchReadme(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const-string v0, ""
    const-string v1, "README.md"
    invoke-static {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->fetchText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# Convenience entry point for a parsed X record: X|group|owner/repo|...
.method public static fetchMappedModuleInfo(Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-eqz p0, :missing
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->type:Ljava/lang/String;
    const-string v1, "X"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :missing
    const/4 v0, 0x2
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->getField(I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :missing
    const-string v1, "ModuleInfo.txt"
    invoke-static {v0, p1, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->fetchText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    return-object v2
    :missing
    const/4 v0, 0x0
    return-object v0
.end method
