.class public final Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
.super Ljava/lang/Object;
.field public final id:Ljava/lang/String;
.field public final repo:Ljava/lang/String;
.field public tag:Ljava/lang/String;
.field public published:Ljava/lang/String;
.field public final names:Ljava/util/ArrayList;
.field public final sizes:Ljava/util/ArrayList;
.field public final digests:Ljava/util/ArrayList;
.field public final urls:Ljava/util/ArrayList;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->id:Ljava/lang/String;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->repo:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->published:Ljava/lang/String;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->sizes:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->digests:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->urls:Ljava/util/ArrayList;
    return-void
.end method

# GitHub "releases/latest" JSON -> assets (name, size, digest, browser_download_url); null on any error
.method public static parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    .locals 12
    :try_start
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    invoke-direct {v0, p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v10, ""
    const-string v2, "tag_name"
    invoke-virtual {v1, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    const-string v2, "published_at"
    invoke-virtual {v1, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->published:Ljava/lang/String;
    const-string v2, "assets"
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I
    move-result v3
    const/4 v4, 0x0
    :loop
    if-ge v4, v3, :done
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v5
    add-int/lit8 v4, v4, 0x1
    const-string v6, "name"
    invoke-virtual {v5, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v7, "browser_download_url"
    invoke-virtual {v5, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v8
    if-eqz v8, :loop
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v8
    if-eqz v8, :loop
    const-string v8, "size"
    const-string v9, "0"
    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, "digest"
    invoke-virtual {v5, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    iget-object v11, v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v11, v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->urls:Ljava/util/ArrayList;
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v11, v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v11, v0, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->digests:Ljava/util/ArrayList;
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :done
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    const/4 v0, 0x0
    return-object v0
.end method
