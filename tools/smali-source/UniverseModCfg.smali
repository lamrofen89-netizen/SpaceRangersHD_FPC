.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModCfg;
.super Ljava/lang/Object;

# "CurrentMod=Section\Mod, Section\Sub\Mod, ..." -> list of paths with '/' (original case, no duplicates)
.method public static parse(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 10
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    if-eqz p0, :ret
    const-string v1, "\\r?\\n"
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0
    :line_loop
    if-ge v3, v2, :ret
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    const-string v5, "\ufeff"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :no_bom
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    :no_bom
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    const-string v5, "CurrentMod="
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :line_loop
    const/16 v5, 0xb
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    const-string v5, ","
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v5
    array-length v6, v5
    const/4 v7, 0x0
    :item_loop
    if-ge v7, v6, :line_loop
    aget-object v8, v5, v7
    add-int/lit8 v7, v7, 0x1
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v9
    if-eqz v9, :item_loop
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :item_loop
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :item_loop
    :ret
    return-object v0
.end method
