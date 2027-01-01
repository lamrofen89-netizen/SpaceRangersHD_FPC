.class public final Lio/github/pakompom/spacerangershd/tools/UniverseUtil;
.super Ljava/lang/Object;

.method public static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-nez p0, :ok
    const-string v0, ""
    return-object v0
    :ok
    const/16 v0, 0x5c
    const/16 v1, 0x2f
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    return-object v2
.end method

.method public static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->norm(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# relative path in '/' form: not empty, not absolute, no "..", no ':', no "//", no trailing '/'
.method public static safeRel(Ljava/lang/String;)Z
    .locals 3
    const/4 v0, 0x0
    if-eqz p0, :no
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :no
    const-string v1, "/"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :no
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :no
    const-string v1, ".."
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const-string v1, ":"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const-string v1, "//"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const/4 v0, 0x1
    :no
    return v0
.end method

# plain file name (zip pack name)
.method public static safeName(Ljava/lang/String;)Z
    .locals 3
    const/4 v0, 0x0
    if-eqz p0, :no
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :no
    const-string v1, "/"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const-string v1, "\\"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const-string v1, ".."
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const-string v1, ":"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :no
    const/4 v0, 0x1
    :no
    return v0
.end method

.method public static hostOk(Ljava/lang/String;)Z
    .locals 2
    const/4 v0, 0x1
    if-eqz p0, :bad
    const-string v1, "https://raw.githubusercontent.com/"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :good
    const-string v1, "https://github.com/"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :good
    :bad
    const/4 v0, 0x0
    :good
    return v0
.end method

.method public static hex([B)Ljava/lang/String;
    .locals 6
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "0123456789abcdef"
    array-length v2, p0
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    aget-byte v4, p0, v3
    and-int/lit16 v4, v4, 0xff
    shr-int/lit8 v5, v4, 0x4
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C
    move-result v5
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    and-int/lit8 v4, v4, 0xf
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static readStream(Ljava/io/InputStream;)[B
    .locals 4
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v1, 0x2000
    new-array v1, v1, [B
    :loop
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I
    move-result v2
    if-ltz v2, :done
    const/4 v3, 0x0
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :loop
    :done
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v1
    return-object v1
.end method

# UTF-16 LE/BE (BOM or NUL as 2nd byte), UTF-8 (BOM or none), fallback windows-1251
.method public static decode([B)Ljava/lang/String;
    .locals 9
    array-length v1, p0
    const-string v3, "UTF-8"
    const/4 v4, 0x0
    const/4 v5, 0x2
    if-lt v1, v5, :decode
    const/4 v5, 0x0
    aget-byte v6, p0, v5
    const/4 v5, 0x1
    aget-byte v7, p0, v5
    const/4 v5, -0x1
    if-ne v6, v5, :chk_be
    const/4 v5, -0x2
    if-ne v7, v5, :chk_be
    const-string v3, "UTF-16LE"
    const/4 v4, 0x2
    goto :decode
    :chk_be
    const/4 v5, -0x2
    if-ne v6, v5, :chk_utf8
    const/4 v5, -0x1
    if-ne v7, v5, :chk_utf8
    const-string v3, "UTF-16BE"
    const/4 v4, 0x2
    goto :decode
    :chk_utf8
    const/4 v5, 0x3
    if-lt v1, v5, :chk_nobom16
    const/16 v5, -0x11
    if-ne v6, v5, :chk_nobom16
    const/16 v5, -0x45
    if-ne v7, v5, :chk_nobom16
    const/4 v5, 0x2
    aget-byte v8, p0, v5
    const/16 v5, -0x41
    if-ne v8, v5, :chk_nobom16
    const/4 v4, 0x3
    goto :decode
    :chk_nobom16
    if-nez v7, :decode
    if-eqz v6, :decode
    const-string v3, "UTF-16LE"
    :decode
    sub-int v5, v1, v4
    new-instance v0, Ljava/lang/String;
    invoke-direct {v0, p0, v4, v5, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    const-string v5, "UTF-8"
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :out
    const v5, 0xfffd
    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I
    move-result v5
    if-ltz v5, :out
    const-string v3, "windows-1251"
    const/4 v4, 0x0
    new-instance v0, Ljava/lang/String;
    invoke-direct {v0, p0, v4, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :out
    return-object v0
.end method

.method public static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    :try_start
    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readStream(Ljava/io/InputStream;)[B
    move-result-object v1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->decode([B)Ljava/lang/String;
    move-result-object v2
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-object v2
    :catch
    move-exception v0
    const/4 v2, 0x0
    return-object v2
.end method

.method public static sha1Hex(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    const-string v0, "SHA-1"
    invoke-static {p0, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->hashHex(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static hashHex(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    :try_start
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    const/16 v2, 0x4000
    new-array v2, v2, [B
    :loop
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I
    move-result v3
    if-ltz v3, :done
    const/4 v4, 0x0
    invoke-virtual {v0, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V
    goto :loop
    :done
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B
    move-result-object v0
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->hex([B)Ljava/lang/String;
    move-result-object v5
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-object v5
    :catch
    move-exception v0
    const/4 v5, 0x0
    return-object v5
.end method

.method public static httpText(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    :try_start
    new-instance v0, Ljava/net/URL;
    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
    const/16 v1, 0x3a98
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    const-string v2, "User-Agent"
    const-string v3, "SRHD-Universe-Manager"
    invoke-virtual {v0, v2, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v1
    const/16 v2, 0xc8
    if-ne v1, v2, :bad
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    invoke-static {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->readStream(Ljava/io/InputStream;)[B
    move-result-object v2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->decode([B)Ljava/lang/String;
    move-result-object v3
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-object v3
    :bad
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    const/4 v3, 0x0
    return-object v3
    :catch
    move-exception v0
    const/4 v3, 0x0
    return-object v3
.end method

.method public static download(Ljava/lang/String;Ljava/io/File;)Z
    .locals 8
    :try_start
    new-instance v0, Ljava/net/URL;
    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
    const/16 v1, 0x3a98
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    const/16 v1, 0x7530
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v1
    const/16 v2, 0xc8
    if-ne v1, v2, :bad
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v3, 0x4000
    new-array v3, v3, [B
    :loop
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I
    move-result v4
    if-ltz v4, :done
    const/4 v5, 0x0
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    goto :loop
    :done
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    const/4 v6, 0x1
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return v6
    :bad
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    const/4 v6, 0x0
    return v6
    :catch
    move-exception v0
    const/4 v6, 0x0
    return v6
.end method

# collects relative paths (with '/') of dirs that contain ModuleInfo.txt
.method public static scanLocal(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;I)V
    .locals 9
    const/4 v0, 0x4
    if-gt p3, v0, :end
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :end
    array-length v2, v1
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :end
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-eqz v5, :loop
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/io/File;
    const-string v8, "ModuleInfo.txt"
    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z
    move-result v5
    if-eqz v5, :recurse
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :recurse
    const-string v7, "/"
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    add-int/lit8 v8, p3, 0x1
    invoke-static {v4, v7, p2, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->scanLocal(Ljava/io/File;Ljava/lang/String;Ljava/util/ArrayList;I)V
    goto :loop
    :end
    return-void
.end method

.method public static apiOk(Ljava/lang/String;)Z
    .locals 2
    const/4 v0, 0x0
    if-eqz p0, :out
    const-string v1, "https://api.github.com/repos/"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    :out
    return v0
.end method

# size string (bytes) -> KB as int, 0 when unknown
.method public static kb(Ljava/lang/String;)I
    .locals 4
    const/4 v0, 0x0
    if-eqz p0, :out
    :try_start
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v1
    const/16 v3, 0xa
    shr-long/2addr v1, v3
    long-to-int v0, v1
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    :out
    return v0
    :catch
    move-exception v1
    const/4 v0, 0x0
    goto :out
.end method

# size string (bytes) -> whole megabytes as text ("<1" for tiny files)
.method public static mb(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->kb(Ljava/lang/String;)I
    move-result v0
    shr-int/lit8 v0, v0, 0xa
    if-nez v0, :num
    const-string v1, "<1"
    return-object v1
    :num
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method

# download with a determinate progress bar (percent of the size from the manifest / release), 0 = unknown size
.method private static downloadOnce(Ljava/lang/String;Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Z
    .locals 16
    move-object/from16 v14, p0
    move-object/from16 v12, p1
    move-object/from16 v13, p2
    move-object/from16 v11, p3
    invoke-static {v11}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->kb(Ljava/lang/String;)I
    move-result v10
    :try_start
    new-instance v0, Ljava/net/URL;
    invoke-direct {v0, v14}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
    const/16 v15, 0x3a98
    invoke-virtual {v0, v15}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    const v15, 0x7530
    invoke-virtual {v0, v15}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    const-string v15, "User-Agent"
    const-string v1, "SRHD-Universe-Manager"
    invoke-virtual {v0, v15, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v15, "Accept-Encoding"
    const-string v1, "identity"
    invoke-virtual {v0, v15, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v12}, Ljava/io/File;->length()J
    move-result-wide v6
    const-wide/16 v8, 0x0
    cmp-long v15, v6, v8
    if-lez v15, :fresh
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v15, "bytes="
    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v15, "-"
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v15, "Range"
    invoke-virtual {v0, v15, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :fresh
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v15
    const/4 v5, 0x0
    const/16 v1, 0xce
    if-ne v15, v1, :not_partial
    const/4 v5, 0x1
    goto :open
    :not_partial
    # 416: the leftover does not fit this file, start over next time
    const/16 v1, 0x1a0
    if-ne v15, v1, :not_range_error
    invoke-virtual {v12}, Ljava/io/File;->delete()Z
    goto :bad
    :not_range_error
    const/16 v1, 0xc8
    if-ne v15, v1, :bad
    const-wide/16 v6, 0x0
    :open
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct {v2, v12, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    const/16 v3, 0x4000
    new-array v3, v3, [B
    const/4 v11, -0x1
    :loop
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I
    move-result v4
    if-ltz v4, :done
    const/4 v5, 0x0
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    int-to-long v8, v4
    add-long/2addr v6, v8
    if-lez v10, :loop
    const/16 v5, 0xa
    shr-long v8, v6, v5
    long-to-int v8, v8
    const/16 v5, 0x64
    mul-int/2addr v8, v5
    div-int/2addr v8, v10
    if-eq v8, v11, :loop
    move v11, v8
    const/16 v5, 0x64
    invoke-virtual {v13, v5, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postProgress(II)V
    goto :loop
    :done
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    const/4 v15, 0x1
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return v15
    :bad
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    const/4 v15, 0x0
    return v15
    :catch
    move-exception v0
    const/4 v15, 0x0
    return v15
.end method

# retries while the connection keeps delivering; four attempts without progress give up
.method public static downloadP(Ljava/lang/String;Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Z
    .locals 9
    const/4 v0, 0x0
    :loop
    invoke-virtual {p1}, Ljava/io/File;->length()J
    move-result-wide v1
    invoke-static {p0, p1, p2, p3}, Lio/github/pakompom/spacerangershd/tools/UniverseUtil;->downloadOnce(Ljava/lang/String;Ljava/io/File;Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :failed
    return v3
    :failed
    invoke-virtual {p1}, Ljava/io/File;->length()J
    move-result-wide v4
    const-wide/16 v6, 0x0
    cmp-long v8, v4, v6
    if-lez v8, :give_up
    add-int/lit8 v0, v0, 0x1
    cmp-long v8, v4, v1
    if-lez v8, :counted
    const/4 v0, 0x0
    :counted
    const/4 v8, 0x4
    if-ge v0, v8, :give_up
    const-string v6, "Связь прервалась, продолжаю загрузку…"
    invoke-virtual {p2, v6}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    const-wide/16 v6, 0x1388
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V
    goto :loop
    :give_up
    const/4 v3, 0x0
    return v3
.end method


.method public static mbOfKb(I)Ljava/lang/String;
    .locals 2
    shr-int/lit8 v0, p0, 0xa
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method
