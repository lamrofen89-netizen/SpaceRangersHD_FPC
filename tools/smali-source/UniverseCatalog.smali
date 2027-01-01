.class public final Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;
.super Ljava/lang/Object;

.method public static internal(Ljava/lang/String;)Z
    .locals 2
    const/4 v0, 0x1
    const-string v1, "base"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "sol"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "kot"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "zel"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "den"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "fairan"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "other"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const/4 v0, 0x0
    :yes
    return v0
.end method

# base URL (ending with '/') of a group's manifest, or null when the group is not served from a raw manifest
.method public static baseFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-eqz p1, :internal
    const-string v0, "https://raw.githubusercontent.com/"
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :internal
    const-string v0, "/"
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :has_slash
    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    :has_slash
    return-object p1
    :internal
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->internal(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :build
    const/4 v0, 0x0
    return-object v0
    :build
    const-string v0, "https://raw.githubusercontent.com/space-rangers-universe/universe/main/"
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# loads (once per refresh) the manifests of every group the app can serve; partial results are kept
.method public static loadAll(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    .locals 15
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseState;->catalog:Ljava/util/ArrayList;
    if-eqz v0, :load
    return-object v0
    :load
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v12, Ljava/util/ArrayList;
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->getCachedIndex()Ljava/lang/String;
    move-result-object v1
    if-nez v1, :have_idx
    return-object v0
    :have_idx
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->parseAll(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v13
    sput-object v13, Lio/github/pakompom/spacerangershd/tools/UniverseState;->indexRecords:Ljava/util/ArrayList;
    const-string v14, "G"
    invoke-static {v13, v14}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->selectType(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v14
    sput-object v14, Lio/github/pakompom/spacerangershd/tools/UniverseState;->indexGroups:Ljava/util/ArrayList;
    const-string v14, "X"
    invoke-static {v13, v14}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->selectType(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v14
    sput-object v14, Lio/github/pakompom/spacerangershd/tools/UniverseState;->indexMappings:Ljava/util/ArrayList;
    const-string v14, "Y"
    invoke-static {v13, v14}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->selectType(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v14
    sput-object v14, Lio/github/pakompom/spacerangershd/tools/UniverseState;->indexOptions:Ljava/util/ArrayList;
    const-string v2, "\\r?\\n"
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0
    :line_loop
    if-ge v3, v2, :store
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    const-string v5, "G|"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :line_loop
    const-string v5, "\\|"
    const/4 v6, -0x1
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v4
    array-length v5, v4
    const/4 v6, 0x2
    if-lt v5, v6, :line_loop
    const/4 v6, 0x1
    aget-object v6, v4, v6
    const-string v7, ""
    const/16 v8, 0xa
    if-lt v5, v8, :no_url
    const/16 v8, 0x9
    aget-object v7, v4, v8
    :no_url
    invoke-static {v6, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->baseFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    if-nez v8, :internal_group
    const-string v9, "https://github.com/"
    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :line_loop
    invoke-static {p0, v6, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->fetchRelease(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    move-result-object v9
    if-eqz v9, :line_loop
    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :line_loop
    :internal_group
    const-string v9, "Загрузка манифеста: "
    invoke-virtual {v9, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {p0, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    const-string v9, "manifest.txt"
    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-static {v9}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->httpText(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    if-eqz v9, :line_loop
    invoke-static {v6, v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    move-result-object v9
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :line_loop
    :store
    sput-object v12, Lio/github/pakompom/spacerangershd/tools/UniverseState;->releases:Ljava/util/ArrayList;
    sput-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseState;->catalog:Ljava/util/ArrayList;
    return-object v0
.end method

.method public static findMod(Ljava/util/ArrayList;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    .locals 4
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0x0
    :loop
    if-ge v1, v0, :none
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    add-int/lit8 v1, v1, 0x1
    iget-object v3, v2, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v3, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :loop
    return-object v2
    :none
    const/4 v2, 0x0
    return-object v2
.end method

.method public static localRels(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    .locals 4
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "game"
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v2, Ljava/io/File;
    const-string v3, "Mods"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v3, ""
    const/4 v1, 0x0
    invoke-static {v2, v3, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->scanLocal(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;I)V
    return-object v0
.end method

.method public static localKeySet(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashSet;
    .locals 5
    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->localRels(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :loop
    :done
    return-object v0
.end method

# fills outRefs with mods listed in ModCFG but not installed and present in the catalog; returns the summary text
.method public static buildImport(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 16
    move-object/from16 v14, p1
    move-object/from16 v15, p2
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseState;->cfg:Ljava/util/ArrayList;
    invoke-static/range {p0 .. p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->localKeySet(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashSet;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    :loop
    if-ge v4, v3, :done
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v1, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :not_local
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :not_local
    invoke-static {v14, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->findMod(Ljava/util/ArrayList;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    move-result-object v10
    if-nez v10, :in_catalog
    invoke-static {v9, v15}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->assetFor(Ljava/lang/String;Ljava/util/ArrayList;)Z
    move-result v10
    if-eqz v10, :absent
    add-int/lit8 v6, v6, 0x1
    goto :loop
    :absent
    add-int/lit8 v7, v7, 0x1
    const/16 v11, 0x1e
    if-gt v7, v11, :loop
    const-string v11, "\n• "
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :loop
    :in_catalog
    add-int/lit8 v6, v6, 0x1
    iget-object v11, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v11, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Ljava/lang/String;
    const-string v12, "Группа: "
    iget-object v13, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->id:Ljava/lang/String;
    invoke-virtual {v12, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v12
    new-instance v13, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v13, v10, v9, v11, v12}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :done
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "В ModCFG: "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v9, ". Уже установлено: "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v9, ". Можно скачать из каталога: "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v9, ". Нет в каталоге: "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    if-eqz v7, :no_absent
    const-string v9, ":"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    :no_absent
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    return-object v8
.end method

# fills outRefs with installed mods whose files differ from the catalog manifest; returns the summary text
.method public static buildUpdates(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 14
    move-object/from16 v13, p2
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->localRels(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0
    :loop
    if-ge v2, v1, :done
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1
    invoke-static {v6}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-static {p1, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->findMod(Ljava/util/ArrayList;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    move-result-object v7
    if-nez v7, :known
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :known
    add-int/lit8 v3, v3, 0x1
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "Проверка "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v9, "/"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    invoke-static {p0, v7, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->diffCount(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)I
    move-result v8
    if-lez v8, :loop
    add-int/lit8 v4, v4, 0x1
    iget-object v9, v7, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v9, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    const-string v11, "Группа: "
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v11, v7, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->id:Ljava/lang/String;
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v11, ". Отличается файлов: "
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    new-instance v11, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v11, v7, v6, v9, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :done
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Установлено модов: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ". Есть в каталоге: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ". Отличаются от каталога: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ". Не найдены в каталоге: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ". Обновлений внешних архивов: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p0, v13}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->externalUpdates(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)I
    move-result v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    return-object v6
.end method

# mode 0: ModCFG import report, mode 1: updates report
.method public static run(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    .locals 8
    const/4 v0, 0x0
    invoke-virtual {p0, v0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postProgress(II)V
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->loadAll(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-eqz v1, :have
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postHideProgress()V
    const-string v1, "Каталог не загружен: проверьте сеть и нажмите ОБНОВИТЬ"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
    :have
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    if-nez p1, :updates
    invoke-static {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->buildImport(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x1
    goto :post
    :updates
    invoke-static {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->buildUpdates(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x2
    :post
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postHideProgress()V
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
    invoke-direct {v4, p0, v3, v2, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/String;Ljava/util/ArrayList;)V
    invoke-virtual {p0, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

# "https://github.com/owner/repo[/|.git]" -> "owner/repo" or null
.method public static repoOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    if-eqz p0, :bad
    const-string v0, "https://github.com/"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :bad
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :no_slash
    const/4 v2, 0x0
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -0x1
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    :no_slash
    const-string v2, ".git"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :no_git
    const/4 v2, 0x0
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -0x4
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    :no_git
    const/16 v2, 0x2f
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I
    move-result v2
    if-lez v2, :bad
    return-object v1
    :bad
    const/4 v0, 0x0
    return-object v0
.end method

.method public static fetchRelease(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    .locals 5
    invoke-static {p2}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->repoOf(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :none
    const-string v1, "Загрузка релиза: "
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    const-string v1, "https://api.github.com/repos/"
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "/releases/latest"
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->apiOk(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :none
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->httpText(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :none
    invoke-static {p1, v0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    move-result-object v3
    return-object v3
    :none
    const/4 v3, 0x0
    return-object v3
.end method

# "01-XenoMods-1.3.0.zip" -> "xenomods", "FHD_FON.zip" -> "fhd_fon"
.method public static assetBase(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    const-string v1, ".zip"
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :no_zip
    const/4 v1, 0x0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -0x4
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    :no_zip
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C
    move-result v2
    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z
    move-result v2
    if-eqz v2, :no_lead
    const/16 v2, 0x2d
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I
    move-result v3
    if-lez v3, :no_lead
    add-int/lit8 v3, v3, 0x1
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :no_lead
    const/16 v2, 0x2d
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v3
    if-lez v3, :done
    add-int/lit8 v4, v3, 0x1
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-ge v4, v1, :done
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C
    move-result v1
    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z
    move-result v1
    if-eqz v1, :done
    const/4 v1, 0x0
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    :done
    return-object v0
.end method

.method public static hasBase(Ljava/util/HashSet;Ljava/lang/String;)Z
    .locals 6
    const-string v0, "/"
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :no
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :loop
    const/4 v5, 0x1
    return v5
    :no
    const/4 v5, 0x0
    return v5
.end method

.method public static hasRef(Ljava/util/ArrayList;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;I)Z
    .locals 5
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0x0
    :loop
    if-ge v1, v0, :no
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    add-int/lit8 v1, v1, 0x1
    iget-object v3, v2, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->rel:Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    if-ne v3, p1, :loop
    iget v4, v2, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->idx:I
    if-ne v4, p2, :loop
    const/4 v3, 0x1
    return v3
    :no
    const/4 v3, 0x0
    return v3
.end method

# module key -> release archive whose base name is one of the key's path segments (adds one ref per archive)
.method public static assetFor(Ljava/lang/String;Ljava/util/ArrayList;)Z
    .locals 12
    sget-object v0, Lio/github/pakompom/spacerangershd/tools/UniverseState;->releases:Ljava/util/ArrayList;
    if-nez v0, :have
    const/4 v1, 0x0
    return v1
    :have
    const-string v1, "/"
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    :rel_loop
    if-ge v4, v3, :no
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    add-int/lit8 v4, v4, 0x1
    iget-object v6, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I
    move-result v7
    const/4 v8, 0x0
    :asset_loop
    if-ge v8, v7, :rel_loop
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/lang/String;
    invoke-static {v9}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->assetBase(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    add-int/lit8 v8, v8, 0x1
    const-string v11, "_fix"
    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v11
    if-nez v11, :asset_loop
    invoke-virtual {v1, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v10, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v10
    if-eqz v10, :asset_loop
    add-int/lit8 v8, v8, -0x1
    invoke-static {p1, v5, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->hasRef(Ljava/util/ArrayList;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;I)Z
    move-result v10
    if-nez v10, :found
    iget-object v10, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-static {v10}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->mb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    const-string v11, "Релиз "
    iget-object v6, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    invoke-virtual {v11, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    const-string v6, " • "
    invoke-virtual {v11, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-virtual {v11, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    const-string v6, " МБ • архив целиком"
    invoke-virtual {v11, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    new-instance v6, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v6, v5, v8, v9, v11}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseRelease;ILjava/lang/String;Ljava/lang/String;)V
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :found
    const/4 v10, 0x1
    return v10
    :no
    const/4 v10, 0x0
    return v10
.end method

# refs for every archive of a release (group page of FHD / XenoMods)
.method public static releaseRefs(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;)Ljava/util/ArrayList;
    .locals 14
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->localKeySet(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashSet;
    move-result-object v1
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;->load(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashMap;
    move-result-object v2
    iget-object v3, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v4
    const/4 v5, 0x0
    :loop
    if-ge v5, v4, :done
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    iget-object v7, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "Релиз "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v9, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, " • "
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->mb(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, " МБ"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {v6}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->assetBase(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-static {v1, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->hasBase(Ljava/util/HashSet;Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :no_local
    const-string v9, " • есть на устройстве"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :no_local
    iget-object v9, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->repo:Ljava/lang/String;
    const-string v10, "|"
    invoke-virtual {v9, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v9, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v2, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v9
    if-eqz v9, :no_reg
    check-cast v9, Ljava/lang/String;
    const/16 v10, 0x7c
    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I
    move-result v10
    const/4 v11, 0x0
    invoke-virtual {v9, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    iget-object v10, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->digests:Ljava/util/ArrayList;
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :newer
    const-string v9, " • установлен менеджером"
    goto :reg_note
    :newer
    const-string v9, " • установлен менеджером, есть обновление"
    :reg_note
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :no_reg
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    new-instance v9, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v9, p1, v5, v6, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseRelease;ILjava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :done
    return-object v0
.end method

# installed-by-manager archives whose digest differs from the current release
.method public static externalUpdates(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)I
    .locals 14
    const/4 v0, 0x0
    sget-object v1, Lio/github/pakompom/spacerangershd/tools/UniverseState;->releases:Ljava/util/ArrayList;
    if-nez v1, :have
    return v0
    :have
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;->load(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/HashMap;
    move-result-object v2
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z
    move-result v3
    if-eqz v3, :go
    return v0
    :go
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    :rel_loop
    if-ge v4, v3, :done
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    add-int/lit8 v4, v4, 0x1
    iget-object v6, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I
    move-result v7
    const/4 v8, 0x0
    :asset_loop
    if-ge v8, v7, :rel_loop
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/lang/String;
    iget-object v10, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->repo:Ljava/lang/String;
    const-string v11, "|"
    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v2, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    add-int/lit8 v8, v8, 0x1
    if-eqz v10, :asset_loop
    check-cast v10, Ljava/lang/String;
    const/16 v11, 0x7c
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I
    move-result v11
    const/4 v12, 0x0
    invoke-virtual {v10, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v12
    add-int/lit8 v11, v11, 0x1
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v10
    add-int/lit8 v8, v8, -0x1
    iget-object v11, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->digests:Ljava/util/ArrayList;
    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1
    invoke-virtual {v12, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v12
    if-nez v12, :asset_loop
    const-string v11, "Установлен тег "
    invoke-virtual {v11, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    const-string v12, ", доступен "
    invoke-virtual {v11, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    iget-object v12, v5, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    invoke-virtual {v11, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    add-int/lit8 v12, v8, -0x1
    new-instance v13, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v13, v5, v12, v9, v11}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseRelease;ILjava/lang/String;Ljava/lang/String;)V
    invoke-virtual {p1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 0x1
    goto :asset_loop
    :done
    return v0
.end method

# group page of an external (GitHub release) group, runs on a worker thread
.method public static releasePage(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    const/4 v0, 0x0
    invoke-virtual {p0, v0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postProgress(II)V
    invoke-static {p0, p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->fetchRelease(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    move-result-object v1
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postHideProgress()V
    if-eqz v1, :fail
    iget-object v2, v1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v2
    if-nez v2, :fail
    invoke-static {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->releaseRefs(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;)Ljava/util/ArrayList;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, " — релиз "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v4, v1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, "\nАрхивов: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, ". Архив копируется в папку игры как есть: Mods, Core, DLL и корневые файлы. Уже существующие .ini и Mods/ModCFG.txt не перезаписываются. Архив проверяется по SHA-256 из релиза. Крупные архивы лучше качать по Wi-Fi."
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
    const/4 v5, 0x6
    invoke-direct {v4, p0, v5, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/String;Ljava/util/ArrayList;)V
    invoke-virtual {p0, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :fail
    const-string v2, "Не удалось получить релиз с GitHub (нет сети или лимит запросов API)"
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
.end method
