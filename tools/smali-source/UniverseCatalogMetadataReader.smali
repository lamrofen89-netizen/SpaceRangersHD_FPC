.class public final Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;
.super Ljava/lang/Object;

# Read one manifest-listed ModuleInfo entry without extracting it to disk.
# Returns decoded text only when path, uniqueness, size and SHA-1 all match.
# Args: (File zipPath, String entryPath, String expectedSize, String expectedSha1)
.method public static read(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    const/4 v0, 0x0
    const/4 v11, 0x0
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3

    if-eqz v1, :return_null
    if-eqz v2, :return_null
    if-eqz v3, :return_null
    if-eqz v4, :return_null

    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v5
    const/16 v6, 0x28
    if-ne v5, v6, :return_null

    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->safeRel(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :return_null
    invoke-static {v5}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5

    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->openZip(Ljava/io/File;)Ljava/util/zip/ZipFile;
    move-result-object v0
    if-eqz v0, :return_null

    :try_start
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v6
    const-wide/16 v8, 0x0
    cmp-long v8, v6, v8
    if-lez v8, :failed
    const-wide/32 v8, 0x100000
    cmp-long v8, v6, v8
    if-gtz v8, :failed

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;
    move-result-object v2
    const/4 v8, 0x0
    const/4 v3, 0x0
    :scan_entries
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z
    move-result v9
    if-eqz v9, :scan_done
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/util/zip/ZipEntry;
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;
    move-result-object v10
    invoke-static {v10}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-static {v10}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->key(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :scan_entries
    add-int/lit8 v8, v8, 0x1
    move-object v3, v9
    goto :scan_entries

    :scan_done
    move-object v2, v4
    const/4 v9, 0x1
    if-ne v8, v9, :failed
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z
    move-result v9
    if-nez v9, :failed
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J
    move-result-wide v8
    cmp-long v8, v8, v6
    if-nez v8, :failed

    invoke-virtual {v0, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;
    move-result-object v11
    new-instance v3, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const-string v4, "SHA-1"
    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v4
    const/16 v8, 0x2000
    new-array v8, v8, [B
    const/4 v10, 0x0

    :read_loop
    invoke-virtual {v11, v8}, Ljava/io/InputStream;->read([B)I
    move-result v9
    if-ltz v9, :read_done
    add-int/2addr v10, v9
    const v5, 0x100000
    if-gt v10, v5, :failed
    const/4 v5, 0x0
    invoke-virtual {v3, v8, v5, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    invoke-virtual {v4, v8, v5, v9}, Ljava/security/MessageDigest;->update([BII)V
    goto :read_loop

    :read_done
    invoke-static {v11}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->closeStream(Ljava/io/InputStream;)V
    const/4 v11, 0x0
    int-to-long v8, v10
    cmp-long v8, v8, v6
    if-nez v8, :failed
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B
    move-result-object v8
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->hex([B)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v8, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :failed
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v8
    invoke-static {v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->decode([B)Ljava/lang/String;
    move-result-object v8
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->closeZip(Ljava/util/zip/ZipFile;)V
    const/4 v0, 0x0
    :try_end
    return-object v8

    :failed
    invoke-static {v11}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->closeStream(Ljava/io/InputStream;)V
    const/4 v11, 0x0
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->closeZip(Ljava/util/zip/ZipFile;)V
    goto :return_null

    :catch_error
    move-exception v8
    invoke-static {v11}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->closeStream(Ljava/io/InputStream;)V
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogMetadataReader;->closeZip(Ljava/util/zip/ZipFile;)V

    :return_null
    const/4 v8, 0x0
    return-object v8
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
.end method

.method private static openZip(Ljava/io/File;)Ljava/util/zip/ZipFile;
    .locals 2
    :try_start
    new-instance v0, Ljava/util/zip/ZipFile;
    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end
    return-object v0
    :catch_error
    move-exception v1
    const/4 v0, 0x0
    return-object v0
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
.end method

.method private static closeStream(Ljava/io/InputStream;)V
    .locals 1
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end
    return-void
    :catch_error
    move-exception v0
    :done
    return-void
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
.end method

.method private static closeZip(Ljava/util/zip/ZipFile;)V
    .locals 1
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end
    return-void
    :catch_error
    move-exception v0
    :done
    return-void
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
.end method
