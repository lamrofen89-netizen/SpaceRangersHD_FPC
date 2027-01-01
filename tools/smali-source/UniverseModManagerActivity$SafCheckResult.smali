.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "UniverseModManagerActivity.java"
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final result:Ljava/lang/String;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;->result:Ljava/lang/String;
    return-void
.end method
.method public run()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckResult;->result:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->finishSafCheck(Ljava/lang/String;)V
    return-void
.end method
