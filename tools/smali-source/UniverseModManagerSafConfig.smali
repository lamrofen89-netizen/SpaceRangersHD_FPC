.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSafConfig;
.super Ljava/lang/Object;
.source "UniverseModManagerSafConfig.java"

.method public static readStatus(Landroid/content/Context;)Ljava/lang/String;
    .locals 15
    :try_start_0
    const-string v0, "mods_manager"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "source_uri"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :no_tree
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-static {v1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    new-instance v14, Ljava/util/ArrayList;
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v7
    :folder_loop
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v8
    if-ge v4, v8, :scan_done
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-static {v1, v8}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v9
    const/4 v10, 0x3
    new-array v10, v10, [Ljava/lang/String;
    const/4 v11, 0x0
    const-string v12, "document_id"
    aput-object v12, v10, v11
    const/4 v11, 0x1
    const-string v12, "_display_name"
    aput-object v12, v10, v11
    const/4 v11, 0x2
    const-string v12, "mime_type"
    aput-object v12, v10, v11
    const/4 v11, 0x0
    const/4 v12, 0x0
    invoke-virtual {v7, v9, v10, v11, v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v9
    if-eqz v9, :next_folder
    :child_loop
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z
    move-result v10
    if-eqz v10, :children_done
    const/4 v10, 0x0
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v10
    const/4 v11, 0x1
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v11
    const/4 v12, 0x2
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v12
    if-eqz v12, :check_files
    const-string v13, "vnd.android.document/directory"
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :check_files
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :child_loop
    :check_files
    if-eqz v11, :child_loop
    const-string v13, "ModuleInfo.txt"
    invoke-virtual {v11, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v13
    if-eqz v13, :check_cfg
    add-int/lit8 v5, v5, 0x1
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :check_cfg
    const-string v13, "ModCFG.txt"
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :child_loop
    add-int/lit8 v6, v6, 0x1
    goto :child_loop
    :children_done
    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :next_folder
    add-int/lit8 v4, v4, 0x1
    goto :folder_loop
    :scan_done
    const/4 v4, 0x0
    const/4 v13, 0x0
    :metadata_scan_loop
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I
    move-result v8
    if-ge v4, v8, :metadata_scan_done
    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-static {v1, v8}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v9
    invoke-static {v7, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSafConfig;->hasModuleMetadata(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    move-result v8
    if-eqz v8, :metadata_next
    add-int/lit8 v13, v13, 0x1
    :metadata_next
    add-int/lit8 v4, v4, 0x1
    goto :metadata_scan_loop
    :metadata_scan_done
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "SAF-сканирование завершено. Проверено папок: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ". ModuleInfo.txt: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ". С корректными Name и SectionEng: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ". ModCFG.txt: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ". Только чтение, файлы не изменялись."
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :no_tree
    const-string v0, "Папка Mods не выбрана. Сначала выберите её в менеджере файлов."
    return-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    move-exception v0
    const-string v0, "Ошибка SAF-сканирования. Проверьте разрешение на выбранную папку и доступность файлового провайдера."
    return-object v0
.end method


.method private static hasModuleMetadata(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    .locals 8
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
    if-eqz v0, :metadata_false
    new-instance v1, Ljava/io/InputStreamReader;
    const-string v2, "UTF-16"
    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    new-instance v2, Ljava/io/BufferedReader;
    invoke-direct {v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    const/4 v3, 0x0
    const/4 v4, 0x0
    :metadata_loop
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :metadata_done
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    const-string v6, "Name="
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :metadata_section
    const-string v6, "Name="
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v6
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v6
    if-lez v6, :metadata_section
    const/4 v3, 0x1
    :metadata_section
    const-string v6, "SectionEng="
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :metadata_loop
    const-string v6, "SectionEng="
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v6
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v6
    if-lez v6, :metadata_loop
    const/4 v4, 0x1
    goto :metadata_loop
    :metadata_done
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    if-eqz v3, :metadata_false
    if-eqz v4, :metadata_false
    const/4 v7, 0x1
    return v7
    :metadata_false
    const/4 v7, 0x0
    return v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :metadata_error
    :metadata_error
    move-exception v0
    const/4 v7, 0x0
    return v7
.end method
