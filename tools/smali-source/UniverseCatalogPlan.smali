.class public final Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;
.super Ljava/lang/Object;

# installable matches of the last check, shown as checkboxes
.field public static refs:Ljava/util/ArrayList;

# Matches missing ModCFG entries (by path) and missing dependencies (by folder name)
# to catalog manifests, and lists the most required installed mods.
.method private static found(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 12
    const-string v0, "\n• "
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    :manifests
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v3, v4, :searched
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    add-int/lit8 v3, v3, 0x1
    iget-object v5, v4, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v5}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v5
    :keys
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :manifests
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :hit
    invoke-virtual {v6, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :keys
    :hit
    const-string v7, " — есть в группе "
    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v7, v4, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->id:Ljava/lang/String;
    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    # only the first group that has the mod becomes a checkbox
    if-nez v2, :keys
    const/4 v2, 0x1
    iget-object v8, v4, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    const-string v9, "Группа: "
    iget-object v10, v4, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->id:Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    new-instance v7, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v7, v4, v6, v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    sget-object v8, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->refs:Ljava/util/ArrayList;
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :keys
    :searched
    if-nez v2, :done
    const-string v7, " — в манифестах не найден; это не значит, что его нет"
    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :done
    return-void
.end method

.method private static matches(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedHashSet;
    .locals 3
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    new-instance v1, Ljava/util/LinkedHashSet;
    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V
    :find
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    if-eqz v2, :done
    const/4 v2, 0x1
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :find
    :done
    return-object v1
.end method

.method public static append(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->refs:Ljava/util/ArrayList;
    const-string v0, "• ([^\\n]+?)  \\[ОШИБКА: каталог мода отсутствует"
    invoke-static {p1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->matches(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedHashSet;
    move-result-object v0
    const-string v1, "MISSING:([^\\]|\\n]+?)(?= \\||\\])"
    invoke-static {p1, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->matches(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedHashSet;
    move-result-object v1

    # a dependency that is also a missing ModCFG entry is listed once
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :dedupe
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :deduped
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    const/16 v4, 0x2f
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v4
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v3}, Ljava/util/AbstractCollection;->remove(Ljava/lang/Object;)Z
    goto :dedupe
    :deduped

    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v3, "\n\nЧто установить"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :lookup
    const-string v0, "\nОтсутствующих модов не найдено."
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :finish
    :lookup
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->loadAll(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    move-result-object v0
    const/4 v4, 0x0
    :each
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v5
    if-ge v4, v5, :note
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-static {v0, v5, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->found(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    add-int/lit8 v4, v4, 0x1
    goto :each
    :note
    const-string v0, "\n\nЗависимости самих этих модов и внешние релизы не проверялись."
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :finish
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
