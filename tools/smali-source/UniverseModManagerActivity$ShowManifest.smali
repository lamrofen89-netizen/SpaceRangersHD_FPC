.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final groupName:Ljava/lang/String;
.field private final result:Ljava/lang/String;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;->groupName:Ljava/lang/String;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;->result:Ljava/lang/String;
    return-void
.end method
.method public run()V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;->groupName:Ljava/lang/String;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ShowManifest;->result:Ljava/lang/String;
    const-string v3, "!!ERROR!!"
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :success
    const/16 v3, 0x9
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestError(Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :success
    invoke-virtual {v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->showManifestResult(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
