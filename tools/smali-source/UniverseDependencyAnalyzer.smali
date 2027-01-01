.class public final Lio/github/pakompom/spacerangershd/tools/UniverseDependencyAnalyzer;
.super Ljava/lang/Object;

.method public static analyze(Landroid/content/Context;)Ljava/lang/String;
    .locals 12
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "game/Mods/ModCFG.txt"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z
    move-result v1
    if-eqz v1, :no_cfg
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readFile(Ljava/io/File;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :read_error
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModCfg;->parse(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v2
    new-instance v3, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v4
    const-string v5, "game/Mods"
    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Локальная проверка ModCFG\n\n"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v5
    const-string v6, "Активных записей: "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, "\n"
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v6, 0x0
    const/4 v7, 0x0
    :loop
    if-ge v6, v5, :summary
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    # Reject unsafe relative paths before constructing any File from ModCFG.
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->safeRel(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :invalid_path
    const-string v0, "."
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :invalid_path
    const-string v0, "./"
    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v11
    if-nez v11, :invalid_path
    const-string v0, "/./"
    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v11
    if-nez v11, :invalid_path
    const-string v0, "/."
    invoke-virtual {v8, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v11
    if-nez v11, :invalid_path
    new-instance v9, Ljava/io/File;
    invoke-direct {v9, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v10, Ljava/io/File;
    const-string v11, "ModuleInfo.txt"
    invoke-direct {v10, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v11, "\n• "
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z
    move-result v11
    if-eqz v11, :missing_dir
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z
    move-result v11
    if-eqz v11, :missing_info
    invoke-static {v10}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readFile(Ljava/io/File;)Ljava/lang/String;
    move-result-object v11
    if-eqz v11, :broken_info
    invoke-static {v11}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleInfoParser;->parse(Ljava/lang/String;)Ljava/util/HashMap;
    move-result-object v11
    invoke-static {v11}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleInfoParser;->validate(Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/String;->length()I
    move-result v10
    if-lez v10, :valid_info
    const-string v10, "  [ОШИБКА: "
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v10, "]"
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :next
    :valid_info
    const-string v9, "  [OK: ModuleInfo разобран, Name проверен; Section необязателен]"
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v7, v7, 0x1
    goto :next
    :invalid_path
    const-string v9, "  [ОШИБКА: небезопасный или некорректный относительный путь; файловая система не проверялась]"
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :next
    :missing_dir
    const-string v9, "  [ОШИБКА: каталог мода отсутствует]"
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :next
    :missing_info
    const-string v9, "  [ОШИБКА: ModuleInfo.txt отсутствует]"
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :next
    :broken_info
    const-string v9, "  [ОШИБКА: ModuleInfo.txt не удалось прочитать]"
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :next
    :next
    add-int/lit8 v6, v6, 0x1
    goto :loop
    :summary
    const-string v6, "\n\nКорректные локальные записи: "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, " из "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    # Full physical scan returns records and integrity metadata in one pass.
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModuleScanner;->scanDetailed(Ljava/io/File;Ljava/util/ArrayList;)Ljava/util/HashMap;
    move-result-object v11
    const-string v9, "records"
    invoke-virtual {v11, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/util/ArrayList;
    const-string v9, "scanErrors"
    invoke-virtual {v11, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/util/ArrayList;
    const-string v10, "scanIncomplete"
    invoke-virtual {v11, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/Boolean;
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v10
    # Preserve scan integrity before v10 is reused as the physical-loop index.
    move v2, v10
    const-string v6, "\n\nПолнота сканирования: "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    if-eqz v10, :scan_complete
    const-string v6, "НЕПОЛНОЕ"
    goto :scan_status_ready
    :scan_complete
    const-string v6, "ПОЛНОЕ"
    :scan_status_ready
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I
    move-result v10
    if-lez v10, :scan_integrity_done
    const-string v6, "\nОшибки обхода: "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v11, 0x0
    :scan_error_loop
    if-ge v11, v10, :scan_integrity_done
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    const-string v7, "\n• "
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v11, v11, 0x1
    goto :scan_error_loop
    :scan_integrity_done
    const-string v6, "\n\nФизически найдено модулей (включая вложенные): "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I
    move-result v9
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/4 v10, 0x0
    :physical_loop
    if-ge v10, v9, :physical_done
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Ljava/util/HashMap;
    const-string v1, "path"
    invoke-virtual {v11, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const-string v6, "\n• "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "active"
    invoke-virtual {v11, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v6
    if-eqz v6, :physical_inactive
    const-string v6, " [активен]"
    goto :physical_status
    :physical_inactive
    const-string v6, " [неактивен]"
    :physical_status
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "error"
    invoke-virtual {v11, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :physical_next
    const-string v6, " [ОШИБКА: "
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    check-cast v0, Ljava/lang/String;
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, "]"
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :physical_next
    add-int/lit8 v10, v10, 0x1
    goto :physical_loop
    :physical_done
    const-string v6, "\n\nТранзитивная проверка Dependence:"
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {v8, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->analyze(Ljava/util/ArrayList;Z)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, "\n\nКонфликты, Priority и сверка с каталогом проверяются отдельно. ModCFG не изменялся."
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :no_cfg
    const-string v0, "Внутренний файл game/Mods/ModCFG.txt не найден. SAF-папки не проверяются."
    return-object v0
    :read_error
    const-string v0, "Внутренний ModCFG.txt найден, но не удалось прочитать его содержимое."
    return-object v0
.end method
