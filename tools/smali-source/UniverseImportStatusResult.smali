.class public final Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final exists:Z

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Z)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-boolean p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;->exists:Z
    return-void
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-boolean v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseImportStatusResult;->exists:Z
    invoke-virtual {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->applyImportStatus(Z)V
    return-void
.end method
