.class public final Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;
.super Ljava/lang/Object;

.method public static deleteTree(Ljava/io/File;)V
    .locals 4
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :file
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :file
    array-length v2, v1
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :file
    aget-object v0, v1, v3
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :file
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    return-void
.end method

.method public static inside(Ljava/io/File;Ljava/io/File;)Z
    .locals 5
    :try_start
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;
    move-result-object v1
    const-string v2, "/"
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return v4
    :catch
    move-exception v0
    const/4 v4, 0x0
    return v4
.end method

# size and SHA-1 of a downloaded pack against its P line (no P line -> accepted, files are verified one by one)
.method public static verifyPack(Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)Z
    .locals 4
    iget-object v0, p1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->packs:Ljava/util/HashMap;
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    if-nez v0, :have
    const/4 v1, 0x1
    return v1
    :have
    invoke-virtual {p0}, Ljava/io/File;->length()J
    move-result-wide v1
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    aget-object v2, v0, v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :size_ok
    const/4 v1, 0x0
    return v1
    :size_ok
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->sha1Hex(Ljava/io/File;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :hash
    const/4 v2, 0x0
    return v2
    :hash
    const/4 v2, 0x1
    aget-object v2, v0, v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    return v1
.end method

# returns the cached/downloaded pack file, or null and err[0] = reason
.method public static ensurePack(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;
    .locals 10
    invoke-static {p2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->safeName(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :name_ok
    const-string v0, "Недопустимое имя пакета в манифесте"
    const/4 v1, 0x0
    aput-object v0, p3, v1
    const/4 v0, 0x0
    return-object v0
    :name_ok
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "univ"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    new-instance v1, Ljava/io/File;
    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :need
    invoke-static {v1, p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->verifyPack(Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :need
    return-object v1
    :need
    invoke-virtual {p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->packUrls(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v2
    const-string v3, ".part"
    invoke-virtual {p2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v5
    const/4 v6, 0x0
    :url_loop
    if-ge v6, v5, :fail
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->hostOk(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :url_loop
    const-string v8, "Загрузка пакета "
    invoke-virtual {v8, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    iget-object v8, p1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->packs:Ljava/util/HashMap;
    invoke-virtual {v8, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, [Ljava/lang/String;
    const/4 v9, 0x0
    if-eqz v8, :nosz
    aget-object v9, v8, v9
    :nosz
    invoke-static {v7, v4, p0, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->downloadP(Ljava/lang/String;Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :url_loop
    invoke-static {v4, p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->verifyPack(Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)Z
    move-result v8
    if-nez v8, :pack_ok
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    goto :url_loop
    :pack_ok
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    invoke-virtual {v4, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v8
    if-eqz v8, :url_loop
    return-object v1
    :fail
    const-string v8, "Не удалось скачать пакет (или не совпала контрольная сумма): "
    invoke-virtual {v8, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const/4 v9, 0x0
    aput-object v8, p3, v9
    const/4 v8, 0x0
    return-object v8
.end method

# Reads only entries that the manifest asks for (zip entry names are never used as paths),
# writes them to stage/<index>, checks size and SHA-1. Returns an error text or null.
.method public static extract(Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/util/HashMap;Ljava/util/HashSet;Ljava/io/File;)Ljava/lang/String;
    .locals 14
    move-object/from16 v10, p1
    move-object/from16 v11, p2
    move-object/from16 v12, p3
    move-object/from16 v13, p4
    new-instance v0, Ljava/util/zip/ZipInputStream;
    new-instance v1, Ljava/io/BufferedInputStream;
    new-instance v2, Ljava/io/FileInputStream;
    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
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
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v11, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    if-eqz v3, :next_entry
    check-cast v3, Ljava/lang/String;
    # take the file only from the pack the manifest assigns it to
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    iget-object v5, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->zips:Ljava/util/ArrayList;
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :next_entry
    invoke-virtual {v12, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :next_entry
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v13, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v5, "SHA-1"
    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v5
    new-instance v6, Ljava/io/FileOutputStream;
    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :copy
    invoke-virtual {v0, v7}, Ljava/util/zip/ZipInputStream;->read([B)I
    move-result v8
    if-ltz v8, :copy_done
    const/4 v9, 0x0
    invoke-virtual {v5, v7, v9, v8}, Ljava/security/MessageDigest;->update([BII)V
    invoke-virtual {v6, v7, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V
    goto :copy
    :copy_done
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    invoke-virtual {v4}, Ljava/io/File;->length()J
    move-result-wide v8
    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v8
    iget-object v6, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :mismatch
    invoke-virtual {v5}, Ljava/security/MessageDigest;->digest()[B
    move-result-object v6
    invoke-static {v6}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->hex([B)Ljava/lang/String;
    move-result-object v6
    iget-object v8, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sha1s:Ljava/util/ArrayList;
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :mismatch
    invoke-virtual {v12, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :next_entry
    :mismatch
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v6, "Не совпал размер или SHA-1 файла: "
    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v6, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const-string v6, " (пакет "
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, "; нужно байт: "
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v6, v10, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const-string v6, ", получено: "
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/io/File;->length()J
    move-result-wide v6
    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v6, ")"
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    return-object v8
    :all_done
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    const/4 v1, 0x0
    return-object v1
.end method

# Installs (or reinstalls) one mod of a manifest. Returns null on success, otherwise an error text.
# Only files under Mods/ are written; everything is verified in a staging dir before anything is replaced;
# replaced files are moved to game/.univ_backup/<time>/.
.method public static install(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)Ljava/lang/String;
    .locals 16
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    :try_start
    new-instance v3, Ljava/io/File;
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v4
    const-string v5, "game"
    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v4, "mods/"
    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const-string v5, "/"
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    new-instance v5, Ljava/util/HashMap;
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V
    new-instance v6, Ljava/util/HashSet;
    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V
    iget-object v7, v1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I
    move-result v8
    const/4 v9, 0x0
    :scan
    if-ge v9, v8, :scan_done
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-static {v10}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v12
    if-eqz v12, :scan_next
    invoke-static {v10}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->safeRel(Ljava/lang/String;)Z
    move-result v12
    if-nez v12, :path_ok
    const-string v12, "Небезопасный путь в манифесте: "
    invoke-virtual {v12, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v12
    return-object v12
    :path_ok
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v12
    invoke-virtual {v5, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    iget-object v12, v1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->zips:Ljava/util/ArrayList;
    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v12
    invoke-virtual {v6, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :scan_next
    add-int/lit8 v9, v9, 0x1
    goto :scan
    :scan_done
    invoke-virtual {v5}, Ljava/util/HashMap;->isEmpty()Z
    move-result v8
    if-eqz v8, :have_files
    const-string v8, "В манифесте нет файлов этого мода"
    return-object v8
    :have_files
    new-instance v7, Ljava/io/File;
    const-string v8, ".univ_stage"
    invoke-direct {v7, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z
    const/4 v8, 0x1
    new-array v8, v8, [Ljava/lang/String;
    new-instance v9, Ljava/util/HashSet;
    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V
    invoke-virtual {v6}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;
    move-result-object v10
    :zip_loop
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z
    move-result v11
    if-eqz v11, :zips_done
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Ljava/lang/String;
    invoke-static {v0, v1, v11, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->ensurePack(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;
    move-result-object v12
    if-nez v12, :pack_ok
    const/4 v13, 0x0
    aget-object v13, v8, v13
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    return-object v13
    :pack_ok
    invoke-static {v12, v1, v5, v9, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->extract(Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/util/HashMap;Ljava/util/HashSet;Ljava/io/File;)Ljava/lang/String;
    move-result-object v13
    if-eqz v13, :zip_loop
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    return-object v13
    :zips_done
    invoke-virtual {v9}, Ljava/util/HashSet;->size()I
    move-result v11
    invoke-virtual {v5}, Ljava/util/HashMap;->size()I
    move-result v12
    if-eq v11, v12, :commit
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    const-string v11, "Не все файлы мода найдены в пакетах каталога"
    return-object v11
    :commit
    new-instance v4, Ljava/io/File;
    const-string v6, ".univ_backup"
    invoke-direct {v4, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v6
    new-instance v8, Ljava/io/File;
    invoke-direct {v8, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;
    move-result-object v10
    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v10
    :commit_loop
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z
    move-result v11
    if-eqz v11, :commit_done
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Ljava/lang/String;
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v12
    iget-object v13, v1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v13
    check-cast v13, Ljava/lang/String;
    new-instance v14, Ljava/io/File;
    invoke-direct {v14, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v3, v14}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->inside(Ljava/io/File;Ljava/io/File;)Z
    move-result v15
    if-nez v15, :inside_ok
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    const-string v4, "Путь вне папки игры: "
    invoke-virtual {v4, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    return-object v4
    :inside_ok
    invoke-virtual {v14}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v15
    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {v14}, Ljava/io/File;->exists()Z
    move-result v15
    if-eqz v15, :no_old
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v8, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v15
    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {v14, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v15
    if-nez v15, :no_old
    invoke-virtual {v14}, Ljava/io/File;->delete()Z
    :no_old
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v7, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v4, v14}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v15
    if-nez v15, :commit_loop
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    const-string v4, "Не удалось записать файл: "
    invoke-virtual {v4, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    return-object v4
    :commit_done
    invoke-static {v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->deleteTree(Ljava/io/File;)V
    const/4 v4, 0x0
    return-object v4
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_all
    :catch_all
    move-exception v4
    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v4
    const-string v5, "Ошибка установки: "
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    return-object v5
.end method

# number of manifest files of this mod that are missing locally or differ in size / SHA-1
.method public static diffCount(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)I
    .locals 13
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "game"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v1, "mods/"
    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->paths:Ljava/util/ArrayList;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    const/4 v5, 0x0
    :loop
    if-ge v4, v3, :done
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-static {v6}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :next
    new-instance v8, Ljava/io/File;
    invoke-direct {v8, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z
    move-result v9
    if-nez v9, :exists
    add-int/lit8 v5, v5, 0x1
    goto :next
    :exists
    invoke-virtual {v8}, Ljava/io/File;->length()J
    move-result-wide v11
    invoke-static {v11, v12}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v9
    iget-object v10, p1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sizes:Ljava/util/ArrayList;
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :size_same
    add-int/lit8 v5, v5, 0x1
    goto :next
    :size_same
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->sha1Hex(Ljava/io/File;)Ljava/lang/String;
    move-result-object v9
    if-eqz v9, :bad
    iget-object v10, p1, Lio/github/pakompom/spacerangershd/tools/UniverseManifest;->sha1s:Ljava/util/ArrayList;
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v9
    if-nez v9, :next
    :bad
    add-int/lit8 v5, v5, 0x1
    :next
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :done
    return v5
.end method

# installs every ref in turn on a worker thread, reports progress through the activity
.method public static runAll(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    .locals 12
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const-string v4, ""
    :loop
    if-ge v1, v0, :done
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    add-int/lit8 v1, v1, 0x1
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Установка "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, "/"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ": "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v7, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {p0, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    iget-object v8, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->rel:Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    if-eqz v8, :internal_ref
    iget v9, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->idx:I
    invoke-static {p0, v8, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseExternal;->installAsset(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseRelease;I)Ljava/lang/String;
    move-result-object v6
    goto :after_inst
    :internal_ref
    iget-object v6, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iget-object v7, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->key:Ljava/lang/String;
    invoke-static {p0, v6, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseInstaller;->install(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    :after_inst
    if-nez v6, :failed
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :failed
    add-int/lit8 v3, v3, 0x1
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v7
    if-nez v7, :loop
    iget-object v7, v5, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    const-string v8, " — "
    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    goto :loop
    :done
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postHideProgress()V
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Готово. Установлено: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ", ошибок: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    if-eqz v3, :no_err
    const-string v7, ". Первая ошибка: "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :no_err
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    new-instance v7, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
    const/4 v8, 0x3
    const/4 v9, 0x0
    invoke-direct {v7, p0, v8, v6, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/String;Ljava/util/ArrayList;)V
    invoke-virtual {p0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
