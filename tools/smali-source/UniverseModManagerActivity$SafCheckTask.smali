.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "UniverseModManagerActivity.java"

.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    return-void
.end method

.method public run()V
    .locals 3

    .prologue
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckTask;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;

    # гард: активность уже закрыта — ничего не делаем
    if-eqz v0, :cond_dead

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z
    move-result v1
    if-nez v1, :cond_dead

    # isDestroyed() есть только с API 17
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x11
    if-lt v1, v2, :cond_alive

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z
    move-result v1
    if-nez v1, :cond_dead

    :cond_alive
    # try { status = readStatus(activity) } catch (Throwable t) { status = "" }
    const-string v1, ""
    :try_start_0
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyAnalyzer;->analyze(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    :try_plan
    invoke-static {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogPlan;->append(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :try_plan_end
    .catch Ljava/lang/Throwable; {:try_plan .. :try_plan_end} :plan_failed
    goto :plan_done
    :plan_failed
    move-exception v2
    const-string v2, "\n\nЧто установить\nКаталог проверить не удалось."
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :plan_done
    invoke-static {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseReportDump;->write(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    goto :cond_got

    :catch_0
    move-exception v2
    const-string v1, "Проверка не выполнена из-за ошибки: "
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1

    :cond_got
    # гард: null вместо строки
    if-nez v1, :cond_post
    const-string v1, ""

    :cond_post
    # повторная проверка: активность могла умереть, пока шло чтение
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z
    move-result v2
    if-nez v2, :cond_dead

    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;
    invoke-direct {v2, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)V
    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_dead
    return-void
.end method
