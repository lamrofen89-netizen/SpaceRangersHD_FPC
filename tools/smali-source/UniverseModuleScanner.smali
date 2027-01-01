.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;
.super Ljava/lang/Object;

# Full recursive scan. A bad ModuleInfo is isolated to its own record;
# it must never abort traversal of sibling directories.
.method public static scan(Ljava/io/File;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 2
    # Legacy API remains a wrapper around the detailed scan.
    invoke-static {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->scanDetailed(Ljava/io/File;Ljava/util/ArrayList;)Ljava/util/HashMap;
    move-result-object v0
    const-string v1, "records"
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/ArrayList;
    return-object v0
.end method

.method public static scanDetailed(Ljava/io/File;Ljava/util/ArrayList;)Ljava/util/HashMap;
    .locals 11
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    if-eqz p0, :detailed_pack
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z
    move-result v2
    if-eqz v2, :detailed_pack
    const-string v2, ""
    const/4 v3, 0x0
    # Build a contiguous six-register window for invoke/range.
    move-object v5, p0
    move-object v6, v2
    move-object v7, p1
    move-object v8, v0
    move v9, v3
    move-object v10, v1
    invoke-static/range {v5 .. v10}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->scanDirSafe(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/ArrayList;)V
    :detailed_pack
    new-instance v2, Ljava/util/HashMap;
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V
    const-string v3, "records"
    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v3, "scanErrors"
    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    xor-int/lit8 v3, v3, 0x1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    const-string v4, "scanIncomplete"
    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v2
.end method

.method private static scanDirSafe(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/ArrayList;)V
    .locals 2
    :safe_try_start
    invoke-static/range {p0 .. p5}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->scanDir(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/ArrayList;)V
    :safe_try_end
    return-void
    .catch Ljava/lang/Exception; {:safe_try_start .. :safe_try_end} :safe_caught
    :safe_caught
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v0, "SCAN_EXCEPTION:"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private static scanDir(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/ArrayList;)V
    .locals 27
    # Copy incoming parameters into explicit local registers. The parameter
    # aliases are above v15 and cannot be used by several 35c instructions.
    move-object/from16 v15, p0
    move-object/from16 v16, p1
    move-object/from16 v17, p2
    move-object/from16 v18, p3
    move/from16 v19, p4
    move-object/from16 v20, p5
    const/16 v0, 0x10
    move/from16 v1, v19
    if-lt v1, v0, :depth_ok
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "DEPTH_LIMIT:"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-object/from16 v7, v16
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    move-object/from16 v1, v20
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
    :depth_ok
    invoke-virtual {v15}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :list_failed
    array-length v2, v1
    const/4 v3, 0x0
    :child_loop
    if-ge v3, v2, :dir_done
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-eqz v5, :child_loop
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v5
    move-object/from16 v7, v16
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v6
    if-nez v6, :join_path
    move-object v6, v5
    goto :path_ready
    :join_path
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    move-object/from16 v7, v16
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "/"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    :path_ready
    new-instance v7, Ljava/io/File;
    const-string v8, "ModuleInfo.txt"
    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z
    move-result v8
    if-eqz v8, :recurse_child
    move-object/from16 v21, v4
    move-object/from16 v22, v6
    move-object/from16 v23, v17
    invoke-static/range {v21 .. v23}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->makeRecord(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/HashMap;
    move-result-object v8
    move-object/from16 v7, v18
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :recurse_child
    move/from16 v8, v19
    add-int/lit8 v8, v8, 0x1
    move-object v9, v4
    move-object v10, v6
    move-object/from16 v11, v17
    move-object/from16 v12, v18
    move v13, v8
    move-object/from16 v14, v20
    invoke-static/range {v9 .. v14}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->scanDirSafe(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/ArrayList;)V
    goto :child_loop
    :list_failed
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "LIST_FILES_NULL:"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-object/from16 v7, v16
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    move-object/from16 v1, v20
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :dir_done
    return-void
.end method

.method private static makeRecord(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/HashMap;
    .locals 7
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    const-string v1, "path"
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "active"
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {p2, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->containsPath(Ljava/util/ArrayList;Ljava/lang/String;)Z
    move-result v2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    new-instance v1, Ljava/io/File;
    const-string v2, "ModuleInfo.txt"
    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :record_try_start
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readFile(Ljava/io/File;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :record_read_fail
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleInfoParser;->parse(Ljava/lang/String;)Ljava/util/HashMap;
    move-result-object v2
    const-string v3, "meta"
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleInfoParser;->validate(Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    if-lez v4, :record_done
    const-string v4, "error"
    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :record_done
    :record_read_fail
    const-string v3, "error"
    const-string v4, "ModuleInfo.txt не удалось прочитать"
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :record_done
    :record_try_end
    goto :record_return
    .catch Ljava/lang/Exception; {:record_try_start .. :record_try_end} :record_exception
    :record_exception
    move-exception v5
    const-string v3, "error"
    const-string v4, "Ошибка обработки ModuleInfo.txt"
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :record_return
    return-object v0
.end method

.method private static containsPath(Ljava/util/ArrayList;Ljava/lang/String;)Z
    .locals 3
    if-eqz p0, :not_found
    const/4 v0, 0x0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v1
    :active_loop
    if-ge v0, v1, :not_found
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :active_next
    const/4 v0, 0x1
    return v0
    :active_next
    add-int/lit8 v0, v0, 0x1
    goto :active_loop
    :not_found
    const/4 v0, 0x0
    return v0
.end method
