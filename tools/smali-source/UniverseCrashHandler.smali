.class public final Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;

.field private final context:Landroid/content/Context;
.field private final previous:Ljava/lang/Thread$UncaughtExceptionHandler;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;->context:Landroid/content/Context;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4
    :try_start
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "UNCAUGHT thread="
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, " | "
    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;->context:Landroid/content/Context;
    invoke-static {v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseDebugLog;->write(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_log
    goto :delegate
    :catch_log
    move-exception v0
    :delegate
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseCrashHandler;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :done
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :done
    return-void
.end method
