.class public final Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;
.super Ljava/lang/Object;

# Active flags need the real ModCFG list.
.method public static cfg(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 3
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v0
    new-instance v1, Ljava/io/FileInputStream;
    new-instance v2, Ljava/io/File;
    const-string p0, "game/Mods/ModCFG.txt"
    invoke-direct {v2, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readStream(Ljava/io/InputStream;)[B
    move-result-object v0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->decode([B)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfg;->parse(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v0
    :try_end
    return-object v0
    :failed
    move-exception v0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
.end method

# does a's Conflict list name b?
.method private static names(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    .locals 6
    const-string v0, "Conflict"
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    const-string v1, "Name"
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const/4 v2, 0x0
    if-eqz v0, :done
    if-eqz v1, :done
    const-string v3, ","
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    const/4 v3, 0x0
    :loop
    array-length v4, v0
    if-ge v3, v4, :done
    aget-object v4, v0, v3
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :yes
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :yes
    const/4 v2, 0x1
    :done
    return v2
.end method

.method private static clash(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    .locals 1
    invoke-static {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->names(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    move-result v0
    if-nez v0, :done
    invoke-static {p1, p0}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->names(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    move-result v0
    :done
    return v0
.end method

# meta of an enabled, readable record, otherwise null
.method private static live(Ljava/lang/Object;)Ljava/util/HashMap;
    .locals 3
    check-cast p0, Ljava/util/HashMap;
    const/4 v0, 0x0
    const-string v1, "error"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :none
    const-string v1, "active"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Boolean;
    if-eqz v1, :none
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-eqz v1, :none
    const-string v1, "meta"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/HashMap;
    :none
    return-object v0
.end method

# local check: an enabled mod that clashes with another enabled one is reported
.method public static status(Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->live(Ljava/lang/Object;)Ljava/util/HashMap;
    move-result-object v0
    if-nez v0, :enabled
    # disabled but otherwise ready: can it be switched on right now?
    const-string v0, "CONNECTABLE"
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done
    invoke-static {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->blockers(Ljava/util/ArrayList;Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :done
    const-string v1, "CONFLICTED:"
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    goto :done
    :enabled
    const/4 v1, 0x0
    :loop
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :done
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    add-int/lit8 v1, v1, 0x1
    if-eq v2, p1, :loop
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->live(Ljava/lang/Object;)Ljava/util/HashMap;
    move-result-object v2
    if-eqz v2, :loop
    invoke-static {v0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->clash(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    move-result v3
    if-eqz v3, :loop
    const-string v3, "Name"
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    const-string v3, "CONFLICT:"
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "ACTIVE"
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    const-string v4, " | "
    if-eqz v3, :append
    const-string p2, "INCONSISTENT_ACTIVE:"
    const-string v4, ""
    :append
    invoke-virtual {p2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    goto :loop
    :done
    return-object p2
.end method

# install kit against itself and against enabled mods
.method public static kit(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 9
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    if-eqz p1, :pairs
    const/4 v2, 0x0
    :installed
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v2, v3, :pairs
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->live(Ljava/lang/Object;)Ljava/util/HashMap;
    move-result-object v3
    add-int/lit8 v2, v2, 0x1
    if-eqz v3, :installed
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :installed
    :pairs
    const/4 v2, 0x0
    :outer
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v2, v3, :end
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    add-int/lit8 v2, v2, 0x1
    move v4, v2
    :inner
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v5
    if-ge v4, v5, :outer
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/util/HashMap;
    add-int/lit8 v4, v4, 0x1
    invoke-static {v3, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->clash(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    move-result v6
    if-eqz v6, :inner
    const-string v6, "\n• "
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "Name"
    invoke-virtual {v3, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const-string v6, " ↔ "
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    goto :inner
    :end
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# first readable record with this Name; enabled ones win
.method private static find(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/HashMap;
    .locals 7
    const/4 v0, 0x0
    const/4 v1, 0x0
    :loop
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :done
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/HashMap;
    add-int/lit8 v1, v1, 0x1
    const-string v3, "error"
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    if-nez v3, :loop
    const-string v3, "meta"
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    if-eqz v3, :loop
    const-string v4, "Name"
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :loop
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->live(Ljava/lang/Object;)Ljava/util/HashMap;
    move-result-object v3
    if-eqz v3, :keep
    return-object v2
    :keep
    if-nez v0, :loop
    move-object v0, v2
    goto :loop
    :done
    return-object v0
.end method

# enabled mods that clash with this one or with a disabled dependency it would need
.method private static blockers(Ljava/util/ArrayList;Ljava/util/HashMap;)Ljava/lang/String;
    .locals 13
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    new-instance v1, Ljava/util/LinkedHashSet;
    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V
    const/4 v2, 0x0
    :queue
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v2, v3, :end
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    const-string v4, "meta"
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    add-int/lit8 v2, v2, 0x1
    if-eqz v3, :queue
    const/4 v4, 0x0
    :active
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v5
    if-ge v4, v5, :deps
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->live(Ljava/lang/Object;)Ljava/util/HashMap;
    move-result-object v5
    add-int/lit8 v4, v4, 0x1
    if-eqz v5, :active
    invoke-static {v3, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->clash(Ljava/util/HashMap;Ljava/util/HashMap;)Z
    move-result v6
    if-eqz v6, :active
    const-string v6, "Name"
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :active
    :deps
    const-string v4, "Dependence"
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-eqz v3, :queue
    const-string v4, ","
    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    :each
    array-length v5, v3
    if-ge v4, v5, :queue
    aget-object v5, v3, v4
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    invoke-static {p0, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->find(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/HashMap;
    move-result-object v5
    if-eqz v5, :each
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->live(Ljava/lang/Object;)Ljava/util/HashMap;
    move-result-object v6
    if-nez v6, :each
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :each
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :each
    :end
    const-string v2, ", "
    invoke-static {v2, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v2
    return-object v2
.end method
