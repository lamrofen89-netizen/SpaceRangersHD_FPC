.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$IndexFetch;
.super Ljava/lang/Object;
.source "UniverseModManagerActivity.java"
.implements Ljava/lang/Runnable;
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$IndexFetch;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    return-void
.end method
.method public run()V
    .locals 13
    const-string v0, "Ошибка загрузки каталога: "
    const/4 v1, 0x0
    :try_start
    new-instance v2, Ljava/net/URL;
    const-string v3, "https://raw.githubusercontent.com/space-rangers-universe/universe/main/index.txt"
    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v2
    check-cast v2, Ljava/net/HttpURLConnection;
    const/16 v3, 0x2ee0
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v3
    const/16 v4, 0xc8
    if-ne v3, v4, :http_error
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v3
    new-instance v4, Ljava/util/Scanner;
    const-string v5, "UTF-8"
    invoke-direct {v4, v3, v5}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    const-string v5, "неизвестна"
    const/4 v6, 0x0
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :read_loop
    invoke-virtual {v4}, Ljava/util/Scanner;->hasNextLine()Z
    move-result v7
    if-eqz v7, :read_done
    invoke-virtual {v4}, Ljava/util/Scanner;->nextLine()Ljava/lang/String;
    move-result-object v7
    const-string v8, "V|"
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :check_group
    move-object v5, v7
    :check_group
    const-string v8, "G|"
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :check_x
    add-int/lit8 v6, v6, 0x1
    goto :append_record
    :check_x
    const-string v8, "X|"
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :check_y
    goto :append_record
    :check_y
    const-string v8, "Y|"
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :read_loop
    :append_record
    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v8, "\n"
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :read_loop
    :read_done
    invoke-virtual {v4}, Ljava/util/Scanner;->close()V
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Каталог Universe доступен.\n"
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v8, "Версия: "
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v8, "\nГрупп в индексе: "
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v8, "\n\nГруппы каталога:\n"
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :deliver
    :http_error
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "HTTP "
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_error
    goto :deliver
    :catch_error
    move-exception v2
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    :deliver
    if-nez v1, :have_result
    const-string v1, "Каталог не вернул данные."
    :have_result
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$IndexFetch;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    new-instance v3, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowResult;
    invoke-direct {v3, v2, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowResult;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
