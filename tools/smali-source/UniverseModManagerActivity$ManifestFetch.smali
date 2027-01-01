.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final groupName:Ljava/lang/String;
.field private final url:Ljava/lang/String;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->groupName:Ljava/lang/String;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->url:Ljava/lang/String;
    return-void
.end method
.method public run()V
    .locals 11
    const-string v0, "Ошибка загрузки манифеста: "
    const/4 v1, 0x0
    const/4 v2, 0x0
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->groupName:Ljava/lang/String;
    const-string v5, "manifest.fetch.begin: "
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-static {v4, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;->write(Landroid/content/Context;Ljava/lang/String;)V
    :try_start
    new-instance v3, Ljava/net/URL;
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->url:Ljava/lang/String;
    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v3
    check-cast v3, Ljava/net/HttpURLConnection;
    const/16 v4, 0x2ee0
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v4
    const/16 v5, 0xc8
    if-ne v4, v5, :http_error
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v4
    new-instance v5, Ljava/util/Scanner;
    const-string v6, "UTF-8"
    invoke-direct {v5, v4, v6}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    :read_loop
    invoke-virtual {v5}, Ljava/util/Scanner;->hasNextLine()Z
    move-result v7
    if-eqz v7, :read_done
    invoke-virtual {v5}, Ljava/util/Scanner;->nextLine()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "\n"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :read_loop
    :read_done
    invoke-virtual {v5}, Ljava/util/Scanner;->close()V
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :deliver
    :http_error
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "!!ERROR!!HTTP "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
    goto :deliver
    :catch_error
    move-exception v3
    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v4
    const-string v5, "manifest.fetch.exception: "
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-static {v4, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;->write(Landroid/content/Context;Ljava/lang/String;)V
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "!!ERROR!!"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    :deliver
    if-nez v1, :have
    const-string v1, "!!ERROR!!Манифест не вернул данные."
    :have
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    new-instance v3, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ManifestFetch;->groupName:Ljava/lang/String;
    invoke-direct {v3, v2, v4, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
