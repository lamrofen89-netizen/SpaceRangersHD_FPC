.class public final Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;
.super Ljava/lang/Object;

.field private static final cache:Ljava/util/HashMap;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->cache:Ljava/util/HashMap;
    return-void
.end method

# Resolve a human-readable description from X mapping: ModuleInfo first, README fallback.
# Successful text is cached in memory by repository + module id. No release asset is requested.
.method public static synchronized resolve(Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    if-eqz p0, :missing
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->type:Ljava/lang/String;
    const-string v1, "X"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :missing
    const/4 v0, 0x2
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->getField(I)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :missing
    if-eqz p1, :empty_module
    move-object v2, p1
    goto :key_ready
    :empty_module
    const-string v2, ""
    :key_ready
    const-string v3, "|"
    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    sget-object v4, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->cache:Ljava/util/HashMap;
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    if-eqz v4, :fetch
    return-object v4
    :fetch
    invoke-static {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->fetchMappedModuleInfo(Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    if-nez v4, :store
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->fetchReadme(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :missing
    :store
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->cache:Ljava/util/HashMap;
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v4
    :missing
    const/4 v0, 0x0
    return-object v0
.end method


.method public static synchronized resolveReadme(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    if-eqz p0, :missing_readme
    const-string v0, "README|"
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->cache:Ljava/util/HashMap;
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    if-eqz v1, :fetch_readme
    return-object v1
    :fetch_readme
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteMetadata;->fetchReadme(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :missing_readme
    sget-object v2, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->cache:Ljava/util/HashMap;
    invoke-virtual {v2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v1
    :missing_readme
    const/4 v0, 0x0
    return-object v0
.end method

.method public static synchronized clear()V
    .locals 1
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseRemoteDescriptionCache;->cache:Ljava/util/HashMap;
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    return-void
.end method
