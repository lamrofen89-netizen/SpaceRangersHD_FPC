.class public final Lio/github/pakompom/spacerangershd/tools/UniverseExternal;
.super Ljava/lang/Object;

# SHA-256 (from the GitHub "digest" field) and size check; unknown digest -> only size is checked
.method public static verifyAsset(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    invoke-virtual {p0}, Ljava/io/File;->length()J
    move-result-wide v0
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :size_ok
    const/4 v0, 0x0
    return v0
    :size_ok
    const-string v0, "sha256:"
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :hash
    const/4 v0, 0x1
    return v0
    :hash
    const-string v1, "SHA-256"
    invoke-static {p0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->hashHex(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :cmp
    const/4 v0, 0x0
    return v0
    :cmp
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v2
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

# returns the verified archive in the app cache or null with err[0] = reason
.method public static fetchAsset(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;I[Ljava/lang/String;)Ljava/io/File;
    .locals 12
    iget-object v0, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    iget-object v1, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->urls:Ljava/util/ArrayList;
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    iget-object v2, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    iget-object v3, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->digests:Ljava/util/ArrayList;
    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->safeName(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :name_ok
    const-string v4, "Недопустимое имя архива в релизе"
    const/4 v5, 0x0
    aput-object v4, p3, v5
    const/4 v4, 0x0
    return-object v4
    :name_ok
    const-string v4, "https://github.com/"
    iget-object v5, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->repo:Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const-string v5, "/releases/download/"
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :url_ok
    const-string v4, "Адрес архива не принадлежит репозиторию релиза"
    const/4 v5, 0x0
    aput-object v4, p3, v5
    const/4 v4, 0x0
    return-object v4
    :url_ok
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->kb(Ljava/lang/String;)I
    move-result v4
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v5
    invoke-virtual {v5}, Ljava/io/File;->getUsableSpace()J
    move-result-wide v5
    const/16 v7, 0xa
    shr-long/2addr v5, v7
    long-to-int v5, v5
    mul-int/lit8 v6, v4, 0x2
    if-ge v5, v6, :space_ok
    const-string v5, "Недостаточно места: нужно примерно (МБ) "
    invoke-static {v6}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->mbOfKb(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 0x0
    aput-object v5, p3, v6
    const/4 v5, 0x0
    return-object v5
    :space_ok
    new-instance v5, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v6
    const-string v7, "univ"
    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z
    const-string v6, "ext_"
    invoke-virtual {v6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/io/File;
    invoke-direct {v7, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v7}, Ljava/io/File;->exists()Z
    move-result v8
    if-eqz v8, :download
    invoke-static {v7, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->verifyAsset(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :download
    return-object v7
    :download
    const-string v8, ".part"
    invoke-virtual {v6, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    new-instance v9, Ljava/io/File;
    invoke-direct {v9, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v8, "Загрузка архива "
    invoke-virtual {v8, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    invoke-static {v1, v9, p0, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->downloadP(Ljava/lang/String;Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Z
    move-result v8
    if-nez v8, :downloaded
    const-string v8, "Не удалось скачать архив: "
    invoke-virtual {v8, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const/4 v10, 0x0
    aput-object v8, p3, v10
    const/4 v8, 0x0
    return-object v8
    :downloaded
    const/4 v8, 0x0
    invoke-virtual {p0, v8, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postProgress(II)V
    const-string v8, "Проверка SHA-256..."
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    invoke-static {v9, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->verifyAsset(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v8
    if-nez v8, :verified
    invoke-virtual {v9}, Ljava/io/File;->delete()Z
    const-string v8, "Не совпали размер или SHA-256 архива: "
    invoke-virtual {v8, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const/4 v10, 0x0
    aput-object v8, p3, v10
    const/4 v8, 0x0
    return-object v8
    :verified
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    invoke-virtual {v9, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v8
    if-nez v8, :renamed
    const-string v8, "Не удалось сохранить архив в кэше"
    const/4 v10, 0x0
    aput-object v8, p3, v10
    const/4 v8, 0x0
    return-object v8
    :renamed
    return-object v7
.end method

# unpacks only Mods/... entries into stage keeping their relative paths; counts[0] = written, counts[1] = skipped
.method public static extractMods(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/io/File;Ljava/io/File;[I)Ljava/lang/String;
    .locals 12
    new-instance v0, Ljava/util/zip/ZipInputStream;
    new-instance v1, Ljava/io/BufferedInputStream;
    new-instance v2, Ljava/io/FileInputStream;
    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    const/16 v7, 0x4000
    new-array v7, v7, [B
    :next_entry
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;
    move-result-object v1
    if-eqz v1, :all_done
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z
    move-result v2
    if-nez v2, :next_entry
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v4, ".univ_"
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :skip
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->safeRel(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :skip
    new-instance v5, Ljava/io/File;
    invoke-direct {v5, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {p2, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->inside(Ljava/io/File;Ljava/io/File;)Z
    move-result v4
    if-eqz v4, :skip
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v4
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z
    new-instance v6, Ljava/io/FileOutputStream;
    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :copy
    invoke-virtual {v0, v7}, Ljava/util/zip/ZipInputStream;->read([B)I
    move-result v8
    if-ltz v8, :copy_done
    const/4 v9, 0x0
    invoke-virtual {v6, v7, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V
    goto :copy
    :copy_done
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    const/4 v8, 0x0
    aget v9, p3, v8
    add-int/lit8 v9, v9, 0x1
    aput v9, p3, v8
    const/16 v10, 0x19
    rem-int/2addr v9, v10
    if-nez v9, :next_entry
    const-string v10, "Распаковка: файлов "
    aget v9, p3, v8
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {p0, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    goto :next_entry
    :skip
    const/4 v8, 0x1
    aget v9, p3, v8
    add-int/lit8 v9, v9, 0x1
    aput v9, p3, v8
    goto :next_entry
    :all_done
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    const/4 v1, 0x0
    return-object v1
.end method

# moves every staged file to gameRoot/<rel>; an existing file goes to backupRoot/<rel>
.method public static commitTree(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Ljava/lang/String;
    .locals 11
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-nez v0, :have
    const/4 v1, 0x0
    return-object v1
    :have
    array-length v1, v0
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :ok
    aget-object v3, v0, v2
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {p1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-eqz v5, :is_file
    const-string v5, "/"
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v3, v4, p2, p3}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->commitTree(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :loop
    return-object v5
    :is_file
    new-instance v5, Ljava/io/File;
    invoke-direct {v5, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {p2, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->inside(Ljava/io/File;Ljava/io/File;)Z
    move-result v6
    if-nez v6, :inside_ok
    const-string v6, "Путь вне папки игры: "
    invoke-virtual {v6, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    return-object v6
    :inside_ok
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v6
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {v5}, Ljava/io/File;->exists()Z
    move-result v6
    if-eqz v6, :no_old
    invoke-static {v4}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->keepExisting(Ljava/lang/String;)Z
    move-result v6
    if-nez v6, :loop
    new-instance v6, Ljava/io/File;
    invoke-direct {v6, p3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v7
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v7
    if-nez v7, :no_old
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :no_old
    invoke-virtual {v3, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v6
    if-nez v6, :loop
    const-string v6, "Не удалось записать файл: "
    invoke-virtual {v6, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    return-object v6
    :ok
    const/4 v1, 0x0
    return-object v1
.end method

# installs the Mods/ part of one release archive; returns null on success
.method public static installAsset(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;I)Ljava/lang/String;
    .locals 13
    :try_start
    const/4 v0, 0x1
    new-array v0, v0, [Ljava/lang/String;
    invoke-static {p0, p1, p2, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->fetchAsset(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;I[Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
    if-nez v1, :got
    const/4 v2, 0x0
    aget-object v2, v0, v2
    return-object v2
    :got
    new-instance v3, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v4
    const-string v5, "game"
    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v2, Ljava/io/File;
    const-string v5, ".univ_stage_ext"
    invoke-direct {v2, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    const/4 v5, 0x2
    new-array v5, v5, [I
    const-string v6, "Распаковка архива..."
    invoke-virtual {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    invoke-static {p0, v1, v2, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->extractMods(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/io/File;Ljava/io/File;[I)Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :extracted
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    return-object v6
    :extracted
    const/4 v6, 0x0
    aget v6, v5, v6
    if-nez v6, :have_files
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    const-string v6, "В архиве нет подходящих файлов (пустой архив или небезопасные пути)"
    return-object v6
    :have_files
    new-instance v6, Ljava/io/File;
    const-string v7, ".univ_backup"
    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v7
    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v7
    new-instance v8, Ljava/io/File;
    invoke-direct {v8, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v6, "Перенос файлов в Mods..."
    invoke-virtual {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    const-string v6, ""
    invoke-static {v2, v6, v3, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->commitTree(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Ljava/lang/String;
    move-result-object v6
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    if-eqz v6, :committed
    return-object v6
    :committed
    iget-object v6, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->names:Ljava/util/ArrayList;
    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    iget-object v7, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->digests:Ljava/util/ArrayList;
    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    iget-object v8, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->repo:Ljava/lang/String;
    iget-object v9, p1, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->tag:Ljava/lang/String;
    invoke-static {p0, v8, v6, v7, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseRegistry;->put(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    const/4 v6, 0x0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_all
    return-object v6
    :catch_all
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Ошибка установки архива: "
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method

# user data that is not overwritten when the file already exists: *.ini settings and Mods/ModCFG.txt
.method public static keepExisting(Ljava/lang/String;)Z
    .locals 3
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, ".ini"
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :keep
    const-string v1, "mods/modcfg.txt"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    :keep
    return v2
.end method
