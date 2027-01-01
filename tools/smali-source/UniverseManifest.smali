.class public final Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
.super Ljava/lang/Object;
.field public final id:Ljava/lang/String;
.field public final base:Ljava/lang/String;
.field public bprefix:Ljava/lang/String;
.field public final packs:Ljava/util/HashMap;
.field public final paths:Ljava/util/ArrayList;
.field public final sizes:Ljava/util/ArrayList;
.field public final sha1s:Ljava/util/ArrayList;
.field public final zips:Ljava/util/ArrayList;
.field public final mods:Ljava/util/LinkedHashMap;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->id:Ljava/lang/String;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->base:Ljava/lang/String;
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->packs:Ljava/util/HashMap;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sizes:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sha1s:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->zips:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    return-void
.end method

# V|ver|date  P|zip|size|sha1  F|path|size|sha1|zip  B|url-prefix ; other lines are ignored
.method public static parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    .locals 12
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    invoke-direct {v0, p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    if-eqz p2, :ret
    const-string v1, "\\r?\\n"
    invoke-virtual {p2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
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
    move-result-object v5
    array-length v6, v5
    const/4 v7, 0x2
    if-lt v6, v7, :loop
    const/4 v7, 0x0
    aget-object v8, v5, v7
    const-string v9, "F"
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :do_f
    const-string v9, "P"
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :do_p
    const-string v9, "B"
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :do_b
    goto :loop

    :do_b
    const/4 v7, 0x1
    aget-object v8, v5, v7
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v8
    iput-object v8, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->bprefix:Ljava/lang/String;
    goto :loop

    :do_p
    const/4 v7, 0x4
    if-lt v6, v7, :loop
    const/4 v7, 0x2
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x2
    aget-object v9, v5, v8
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    const/4 v8, 0x0
    aput-object v9, v7, v8
    const/4 v8, 0x3
    aget-object v9, v5, v8
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    const/4 v8, 0x1
    aput-object v9, v7, v8
    aget-object v9, v5, v8
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    iget-object v10, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->packs:Ljava/util/HashMap;
    invoke-virtual {v10, v9, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :loop

    :do_f
    const/4 v7, 0x5
    if-lt v6, v7, :loop
    const/4 v7, 0x1
    aget-object v8, v5, v7
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const-string v10, "mods/"
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v9
    if-nez v9, :has_mods
    invoke-virtual {v10, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    :has_mods
    iget-object v9, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const/4 v7, 0x2
    aget-object v9, v5, v7
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    iget-object v10, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const/4 v7, 0x3
    aget-object v9, v5, v7
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    iget-object v10, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sha1s:Ljava/util/ArrayList;
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const/4 v7, 0x4
    aget-object v9, v5, v7
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    iget-object v10, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->zips:Ljava/util/ArrayList;
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const-string v10, "mods/"
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :loop
    const-string v10, "/moduleinfo.txt"
    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :loop
    invoke-virtual {v9}, Ljava/lang/String;->length()I
    move-result v10
    const/16 v11, 0xf
    sub-int/2addr v10, v11
    const/4 v11, 0x5
    if-le v10, v11, :loop
    invoke-virtual {v9, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    iget-object v10, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v10, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :loop

    :ret
    return-object v0
.end method

# candidate download URLs for a pack, in order of preference
.method public packUrls(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 5
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->bprefix:Ljava/lang/String;
    if-eqz v1, :no_b
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2
    if-eqz v2, :no_b
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :no_b
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->base:Ljava/lang/String;
    const-string v2, "files/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-object v0
.end method
