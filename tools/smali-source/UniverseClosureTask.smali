.class public final Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;

# Selected mods -> transitive Dependence closure from catalog ModuleInfo -> confirm -> install.
# A visited set makes cycles (FHDBG <-> FHDDynamicBG) safe; reverse dependencies are never added.
.field private final a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final q:Ljava/util/ArrayList;
.field private final picked:I
.field private final lost:Ljava/lang/StringBuilder;
.field private final seen:Ljava/util/HashSet;
.field private final want:Ljava/util/HashMap;
.field private ready:Z
.field private kit:Ljava/util/ArrayList;
.field private records:Ljava/util/ArrayList;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->q:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v0
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->picked:I
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->lost:Ljava/lang/StringBuilder;
    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->seen:Ljava/util/HashSet;
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->want:Ljava/util/HashMap;
    return-void
.end method

.method private static leaf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    const/16 v0, 0x2f
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v0
    add-int/lit8 v0, v0, 0x1
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private note(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->lost:Ljava/lang/StringBuilder;
    const-string v1, "\n• "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
.end method

.method private info(Lio/github/pakompom/spacerangershd/tools/UniverseModRef;)Ljava/lang/String;
    .locals 9
    iget-object v0, p1, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iget-object v1, p1, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->key:Ljava/lang/String;
    const-string v2, "mods/"
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "/moduleinfo.txt"
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    :loop
    iget-object v3, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v2, v4, :none
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-static {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :hit
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :hit
    iget-object v4, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->zips:Ljava/util/ArrayList;
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    const/4 v5, 0x1
    new-array v5, v5, [Ljava/lang/String;
    iget-object v6, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-static {v6, v0, v4, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->ensurePack(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;
    move-result-object v4
    if-eqz v4, :none
    iget-object v5, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    iget-object v6, v0, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sha1:Ljava/util/ArrayList;
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-static {v4, v3, v5, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->read(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :none
    const/4 v3, 0x0
    return-object v3
.end method

# The only catalog mod whose folder is the dependency name; several paths are never guessed.
.method private candidate(Ljava/util/ArrayList;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    .locals 11
    invoke-static {p2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/util/LinkedHashMap;
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :manifests
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :done
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iget-object v4, v3, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v4
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
    :keys
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :manifests
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->leaf(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :keys
    invoke-virtual {v1, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :keys
    iget-object v6, v3, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->mods:Ljava/util/LinkedHashMap;
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    iget-object v7, v3, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->id:Ljava/lang/String;
    new-instance v8, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    invoke-direct {v8, v3, v5, v6, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v1, v5, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :keys
    :done
    invoke-virtual {v1}, Ljava/util/HashMap;->size()I
    move-result v2
    const/4 v3, 0x1
    if-ne v2, v3, :bad
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    return-object v1
    :bad
    const-string v3, " — в каталоге не найден по имени папки"
    if-eqz v2, :say
    const-string v3, " — несколько вариантов в каталоге, выберите вручную"
    :say
    invoke-direct {p0, p2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->note(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v1, 0x0
    return-object v1
.end method

.method private resolve()V
    .locals 12
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    new-instance v1, Ljava/io/File;
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "game/Mods"
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->cfg(Landroid/content/Context;)Ljava/util/ArrayList;
    move-result-object v2
    invoke-static {v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->scanDetailed(Ljava/io/File;Ljava/util/ArrayList;)Ljava/util/HashMap;
    move-result-object v1
    const-string v2, "records"
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/ArrayList;
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->records:Ljava/util/ArrayList;
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->kit:Ljava/util/ArrayList;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->seen:Ljava/util/HashSet;

    # installed Names are already satisfied
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :installed
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :selected
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    const-string v4, "meta"
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    if-eqz v3, :installed
    const-string v4, "Name"
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-eqz v3, :installed
    invoke-static {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :installed

    :selected
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->q:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
    :mark
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :load
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    iget-object v4, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->key:Ljava/lang/String;
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->leaf(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :mark

    :load
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalog;->loadAll(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)Ljava/util/ArrayList;
    move-result-object v0
    const/4 v3, 0x0
    :queue
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v3, v4, :end
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    add-int/lit8 v3, v3, 0x1
    invoke-direct {p0, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->info(Lio/github/pakompom/spacerangershd/tools/UniverseModRef;)Ljava/lang/String;
    move-result-object v5
    if-nez v5, :parsed
    iget-object v4, v4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    const-string v5, " — ModuleInfo не прочитан, его зависимости неизвестны"
    invoke-direct {p0, v4, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->note(Ljava/lang/String;Ljava/lang/String;)V
    goto :queue
    :parsed
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleInfoParser;->parse(Ljava/lang/String;)Ljava/util/HashMap;
    move-result-object v5

    # a dependency must really carry the required Name
    iget-object v6, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->want:Ljava/util/HashMap;
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    if-eqz v6, :deps
    const-string v7, "Name"
    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :deps
    const-string v7, " — в найденном моде другое имя"
    invoke-direct {p0, v6, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->note(Ljava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v3, v3, -0x1
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :queue
    :deps
    iget-object v6, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->kit:Ljava/util/ArrayList;
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const-string v6, "Dependence"
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    if-eqz v5, :queue
    const-string v6, ","
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v5
    const/4 v6, 0x0
    :each
    array-length v7, v5
    if-ge v6, v7, :queue
    aget-object v7, v5, v6
    add-int/lit8 v6, v6, 0x1
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z
    move-result v8
    if-nez v8, :each
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :each
    invoke-direct {p0, v0, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->candidate(Ljava/util/ArrayList;Ljava/lang/String;)Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    move-result-object v8
    if-eqz v8, :each
    iget-object v9, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->want:Ljava/util/HashMap;
    invoke-virtual {v9, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :each
    :end
    return-void
.end method

.method private show()V
    .locals 8
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Что нужно установить:"
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->q:Ljava/util/ArrayList;
    const/4 v2, 0x0
    iget v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->picked:I
    :list
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v2, v4, :listed
    if-ne v2, v3, :item
    const-string v5, "\n\nЧто нужно установить вместе:"
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :item
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    iget-object v5, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    const-string v6, "\n• "
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 0x1
    goto :list
    :listed
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->lost:Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-eqz v3, :dialog
    const-string v3, "\n\nЧто недоступно:"
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    :dialog
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->kit:Ljava/util/ArrayList;
    if-eqz v2, :no_conflicts
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->records:Ljava/util/ArrayList;
    invoke-static {v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->kit(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :no_conflicts
    const-string v3, "\n\nКонфликты (вместе не включайте):"
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :no_conflicts
    new-instance v2, Landroid/app/AlertDialog$Builder;
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v3, "Комплект установки"
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v3, "Отмена"
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-nez v1, :open
    const-string v3, "Установить"
    invoke-virtual {v2, v3, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    :open
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

.method private step()V
    .locals 3
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->ready:Z
    :try_start
    if-eqz v0, :work
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->show()V
    return-void
    :work
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->resolve()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :failed
    goto :post
    :failed
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Ошибка проверки зависимостей: "
    invoke-direct {p0, v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->note(Ljava/lang/String;Ljava/lang/String;)V
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->ready:Z
    if-eqz v0, :post
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->lost:Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    goto :stop
    :post
    const/4 v0, 0x1
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->ready:Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :stop
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    const-string v1, "Подготовка установки..."
    invoke-virtual {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->q:Ljava/util/ArrayList;
    invoke-direct {v1, v0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstallTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    new-instance v2, Ljava/lang/Thread;
    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public run()V
    .locals 2
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->ready:Z
    if-nez v0, :ui
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->a:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->tryBegin(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :claimed
    const-string v0, "Загрузка уже идёт. Дождитесь её завершения и повторите."
    invoke-virtual {v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    return-void
    :claimed
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->step()V
    invoke-static {}, Lio/github/pakompom/spacerangershd/tools/UniverseDownloadService;->end()V
    return-void
    :ui
    invoke-direct {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;->step()V
    return-void
.end method
